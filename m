From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Mon, 26 Dec 2022 21:44:15 +0000
Message-ID: <201907.rc1057349747@nixpkgs.nixlore.dev>
In-Reply-To: <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev> <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#discussion_r1057349747
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -188,46 +190,74 @@ in
> [...]
> +              type = types.nullOr (types.submodule { freeformType = configFormat.type; });
> +
> +              default = null;
> +              description = lib.mdDoc "Content of the filter used for this jail.";
> +            };
> +
> +            settings = mkOption {
> +              type = types.submodule { freeformType = settingsFormat.type; };

```suggestion
              type = settingsFormat.type;
```
