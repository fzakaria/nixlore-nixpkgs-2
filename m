From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Mon, 21 Mar 2022 00:48:23 +0000
Message-ID: <164943.rc830701263@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc830677715@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc830677715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r830701263
X-GitHub-Login: ElvishJerricco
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

@mweinelt A ton of this file was just copied from the old makeInitrd. In the case of the `find` pipeline, I figured there must have been *some* reason for it, so I did it the same way instead of what I thought would have been more obvious.
