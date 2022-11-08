From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmem_max: fix multi module conflict
Date: Tue, 08 Nov 2022 12:41:38 +0000
Message-ID: <199504.rc1016583709@nixpkgs.nixlore.dev>
In-Reply-To: <199504.rc1016522138@nixpkgs.nixlore.dev>
References: <199504@nixpkgs.nixlore.dev> <199504.rc1016522138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199504#discussion_r1016583709
X-GitHub-Login: jian-lin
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

`null` is used as a default value to avoid setting `net.core.rmem_max` to `0` (I check on a vps the kernel's default value is 212992, not 0) if `net.core.rmem_max` is not set at all because `null` will be filtered in https://github.com/NixOS/nixpkgs/blob/bc5ad970780580ec272b3a6bc5f9bddf4e250d3c/nixos/modules/config/sysctl.nix#L46.
