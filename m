From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doas: add options for sudo shim
Date: Tue, 18 Jul 2023 06:56:36 +0000
Message-ID: <228387.rc1266317411@nixpkgs.nixlore.dev>
In-Reply-To: <228387.rc1264222003@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev> <228387.rc1264222003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387#discussion_r1266317411
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -43,34 +41,42 @@ let
> [...]
> -      description = lib.mdDoc ''
> +      description = mdDoc ''
>          Whether users of the `wheel` group must provide a password to
>          run commands as super user via {command}`doas`.
>        '';
>      };
>  
> +    sudoShim = mkOption {

I used submodule because technically it is by itself a completely different package, with its own package option and enable option. Which has nothing to do with doas project, only depending on it. A bit like `virtualisation.libvirtd.qemu`.
