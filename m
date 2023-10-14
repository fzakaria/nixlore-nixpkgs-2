From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 14 Oct 2023 14:44:05 +0000
Message-ID: <260006.rc1359431107@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1359230139@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1359230139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1359431107
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,887 +1,675 @@
> [...]
> +        "proxy65"
> +      ] ++ cfg.package.communityModules
> +        ++ mapAttrsToList (k: _: k) (filterAttrs (_: v: v == true) cfg.modules);
> +
> +      modules_disabled = mapAttrsToList (k: _: k) (filterAttrs (_: v: v == false) cfg.modules);
> +
> +      disco_items =
> +        mapAttrsToList (k: v: [ k "${k} HTTP upload endpoint" ]) (filterAttrs (k: v: v.module == "http_upload") cfg.components) ++

this isn't as easy to check as i hoped... i hopped into a `prosody` shell (via `sudo -u prosody prosodyctl shell`) and called `module:list()` - it looks to me that modules are additive as i suspected so i will consider this resolved unless we specifically have a reason to not... agree?
