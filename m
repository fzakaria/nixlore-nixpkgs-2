From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lib/make-disk-image: do not compile a full arch QEMU to convert images
Date: Sat, 29 Apr 2023 00:06:15 +0000
Message-ID: <228801.rc1180888928@nixpkgs.nixlore.dev>
In-Reply-To: <228801.rc1180846515@nixpkgs.nixlore.dev>
References: <228801@nixpkgs.nixlore.dev> <228801.rc1180846515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228801#discussion_r1180888928
X-GitHub-Login: alyssais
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

You're right, I missed the `qemu` binding.  That's confusing.
