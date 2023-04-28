From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lib/make-disk-image: do not compile a full arch QEMU to convert images
Date: Fri, 28 Apr 2023 21:58:27 +0000
Message-ID: <228801.rc1180845767@nixpkgs.nixlore.dev>
In-Reply-To: <228801.patch.b69534e0729c@nixpkgs.nixlore.dev>
References: <228801@nixpkgs.nixlore.dev> <228801.patch.b69534e0729c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228801#discussion_r1180845767
X-GitHub-Login: alyssais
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

There's no VM involved here, right?

```suggestion
          --arg root_logical_bytes "$(${pkgs.qemu-utils}/bin/qemu-img info --output json "$rootDisk" | ${pkgs.jq}/bin/jq '."virtual-size"')" \
```

(Same for EC2.)
