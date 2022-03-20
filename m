From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Sun, 20 Mar 2022 21:47:41 +0000
Message-ID: <164943.rc830677715@nixpkgs.nixlore.dev>
In-Reply-To: <164943.patch.d193ef8a5726@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.patch.d193ef8a5726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r830677715
X-GitHub-Login: mweinelt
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

What do these find statements match? What is the benefit of using the wildcard `*` over `.` here? I think the regex excludes `..`, which wouldn't be matched in the first place with `find . ` or `find root`.
