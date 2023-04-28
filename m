From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lib/make-disk-image: do not compile a full arch QEMU to convert images
Date: Fri, 28 Apr 2023 23:45:27 +0000
Message-ID: <228801.rc1180884355@nixpkgs.nixlore.dev>
In-Reply-To: <228801.rc1180846515@nixpkgs.nixlore.dev>
References: <228801@nixpkgs.nixlore.dev> <228801.rc1180846515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228801#discussion_r1180884355
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-single-disk-zfs-image.nix b/nixos/lib/make-single-disk-zfs-image.nix
> @@ -244,7 +244,7 @@ let
>              ${if formatOpt == "raw" then ''
>              mv $rootDiskImage $out/${rootFilename}
>            '' else ''
> -            ${pkgs.qemu}/bin/qemu-img convert -f raw -O ${formatOpt} ${compress} $rootDiskImage $out/${rootFilename}
> +            ${pkgs.qemu_kvm}/bin/qemu-img convert -f raw -O ${formatOpt} ${compress} $rootDiskImage $out/${rootFilename}

to the best of my knowledge it uses `    ${qemu-common.qemuBinary qemu} \`
and `qemu = buildPackages.qemu_kvm` if I'm not wrong
