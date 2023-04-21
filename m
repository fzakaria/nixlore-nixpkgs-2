From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] networking/nftables: add .tables property and disable ruleset flushing by default
Date: Fri, 21 Apr 2023 17:33:41 +0000
Message-ID: <207758.rc1174018864@nixpkgs.nixlore.dev>
In-Reply-To: <207758.rc1173977512@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev> <207758.rc1173977512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758#discussion_r1174018864
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -124,25 +229,58 @@ in
> [...]
>            name =  "nftables-rules";
>            executable = true;
>            text = ''
>              #! ${pkgs.nftables}/bin/nft -f
> -            flush ruleset
> -            ${if cfg.rulesetFile != null then ''
> +            # previous deletions, if any
> +            include "${deletionsScriptVar}"

yes, we missed an `ensureDeletions` in `ExecReload`
