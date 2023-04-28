From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lib/make-disk-image: do not compile a full arch QEMU to convert images
Date: Fri, 28 Apr 2023 23:44:32 +0000
Message-ID: <228801.rc1180884136@nixpkgs.nixlore.dev>
In-Reply-To: <228801.rc1180845767@nixpkgs.nixlore.dev>
References: <228801@nixpkgs.nixlore.dev> <228801.rc1180845767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228801#discussion_r1180884136
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix b/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
> @@ -85,7 +85,7 @@ in
>          ${pkgs.jq}/bin/jq -n \
>            --arg system_label ${lib.escapeShellArg config.system.nixos.label} \
>            --arg system ${lib.escapeShellArg pkgs.stdenv.hostPlatform.system} \
> -          --arg root_logical_bytes "$(${pkgs.qemu}/bin/qemu-img info --output json "$rootDisk" | ${pkgs.jq}/bin/jq '."virtual-size"')" \
> +          --arg root_logical_bytes "$(${pkgs.qemu_kvm}/bin/qemu-img info --output json "$rootDisk" | ${pkgs.jq}/bin/jq '."virtual-size"')" \

There's one, we are calling make-single-zfs-disk-image here
