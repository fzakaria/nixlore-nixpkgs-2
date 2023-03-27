From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 27 Mar 2023 20:35:18 +0000
Message-ID: <169116.rc1149764001@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1148192553@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1148192553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1149764001
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng.nix b/pkgs/build-support/kernel/make-initrd-ng.nix
> @@ -78,14 +78,14 @@ in
> [...]
>    make-initrd-ng "$contentsPath" ./root
>    mkdir "$out"
>    (cd root && find * .[^.*] -exec touch -h -d '@1' '{}' +)
>    for PREP in $prepend; do
>      cat $PREP >> $out/initrd
>    done
> -  (cd root && find * .[^.*] -print0 | sort -z | cpio -o -H newc -R +0:+0 --reproducible --null | eval -- $compress >> "$out/initrd")
> +  (cd root && find . -print0 | sort -z | cpio -o -H newc -R +0:+0 --reproducible --null | eval -- $compress >> "$out/initrd")

> wondering whether it is intended that the new command includes an extra output `.` compared to the replaced command

Including the root directory in the `find` output is important because it ensures it has the proper mode in the initrd.

> Also [this](https://unix.stackexchange.com/questions/453127) might be an interesting related note. Not sure if applicable here.

I don't believe that's applicable. We aren't unpacking this archive at all; the kernel just reads it into memory at startup. Plus one of the comments in that thread suggests most cpio implementations don't have this problem, including the ones installed on NixOS and macOS.
