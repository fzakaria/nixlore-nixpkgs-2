From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmem_max: fix multi module conflict
Date: Tue, 08 Nov 2022 12:22:06 +0000
Message-ID: <199504.rc1016558505@nixpkgs.nixlore.dev>
In-Reply-To: <199504.rc1016522138@nixpkgs.nixlore.dev>
References: <199504@nixpkgs.nixlore.dev> <199504.rc1016522138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199504#discussion_r1016558505
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -21,11 +21,19 @@ in
> [...]
>  
>      boot.kernel.sysctl = mkOption {
> +      type = types.submodule {
> +        freeformType = types.attrsOf sysctlOption;
> +        options."net.core.rmem_max" = mkOption {
> +          type = types.ints.unsigned // {
> +            merge = loc: defs: foldl (a: b: lib.max a.value b.value) {value = 0;} defs;
> +          };

yes, that's what I'm testing right now, I think that is the right solution.
Just making sure.
