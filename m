From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Mon, 26 Dec 2022 21:16:00 +0000
Message-ID: <201907.rc1057346138@nixpkgs.nixlore.dev>
In-Reply-To: <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev> <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#discussion_r1057346138
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -188,46 +190,74 @@ in
> [...]
> -        type = types.attrsOf types.lines;
> +        type = types.attrsOf (types.submodule {
> +          options = {
> +            enabled = mkOption {
> +              type = types.bool;
> +
> +              default = true;
> +              description = lib.mdDoc "Wether to enable this jail.";

```suggestion
              description = lib.mdDoc "Whether to enable this jail.";
```
