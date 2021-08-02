From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add module for opensnitch
Date: Mon, 02 Aug 2021 12:31:06 +0000
Message-ID: <132319.rc680930393@nixpkgs.nixlore.dev>
In-Reply-To: <132319.patch.94f775024eec@nixpkgs.nixlore.dev>
References: <132319@nixpkgs.nixlore.dev> <132319.patch.94f775024eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132319#discussion_r680930393
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +      environment.etc = listToAttrs (
> +        (map (makePackageRuleFile "opensnitchd/rules") cfg.whitelistPackages)
> +        ++ concatMap (x: mapAttrsToList (n: v: makeHostRuleFile "opensnitchd/rules" n v) x) cfg.whitelistHosts
> +        ++ mapAttrsToList (makeAlwaysRuleFile "opensnitchd/rules") cfg.extraRules
> +      );
> +
> +      environment.systemPackages = if cfg.startUserService then [] else [ opensnitch-ui ];

```suggestion
      environment.systemPackages = mkIf (!cfg.startUserService) [ opensnitch-ui ];
```

Or `optional`/`optionals`.
