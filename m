From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: added QEMU hook option
Date: Mon, 07 Aug 2023 13:26:14 +0000
Message-ID: <247679.rc1285866388@nixpkgs.nixlore.dev>
In-Reply-To: <247679.patch.f38bae46dbe2@nixpkgs.nixlore.dev>
References: <247679@nixpkgs.nixlore.dev> <247679.patch.f38bae46dbe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247679#discussion_r1285866388
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -127,6 +127,14 @@ let
> [...]
>          '';
>        };
> +
> +      hook = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = lib.mdDoc ''
> +          QEMU's hook script.

I think the documentation should cover the `PATH` gotchas mentioned [here](https://discourse.nixos.org/t/libvirt-installing-qemu-hook/385/8?u=tmplt).
