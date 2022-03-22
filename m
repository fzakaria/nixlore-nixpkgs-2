From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Tue, 22 Mar 2022 17:37:41 +0000
Message-ID: <164943.rc832450946@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc830677715@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc830677715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r832450946
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng.nix b/pkgs/build-support/kernel/make-initrd-ng.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  nativeBuildInputs = [makeInitrdNGTool patchelf glibc cpio];
> +} ''
> +  mkdir ./root
> +  make-initrd-ng "$contentsPath" ./root
> +  mkdir "$out"
> +  (cd root && find * .[^.*] -exec touch -h -d '@1' '{}' +)
> +  (cd root && find * .[^.*] -print0 | sort -z | cpio -o -H newc -R +0:+0 --reproducible --null | eval -- $compress >> "$out/initrd")

The biggest difference I would see is that if you `find .` you

1. get `.`, and
2. your name are proceeded with a `./`.

From a bit of testing, the only difference it makes to the archive is whether it contains a `.` entry as the leading `./` are stripped from the names. I don't know if this matters at all, but I suspect not unless it somehow messes with ownership or permissions of the root directory when extracting.

I would also guess that the `.[^.*]` is a mistake (it matches two letter names where the first is `.` and the second is not `.` or `*`). Most likely the intent was `.[^.]*` to get all hidden names (i.e., all `.*` names with the exception of `..`).

Any, if you want the same behaviour, from a `find .` variant, it would be (`%P` excludes the specified starting point)

```
find . -printf '%P\0'
```

It will generate a warning from `cpio` about ignoring the empty line (which is `.` with the `.` suppressed). Given `cpio` strips the leading `./`, another option that just suppresses `.` would be

```
find . -path . -o -print0
```
