From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fail2ban: update bantime options
Date: Wed, 19 Apr 2023 08:50:38 +0000
Message-ID: <226693.rc1171025866@nixpkgs.nixlore.dev>
In-Reply-To: <226693.patch.c70dc0596b73@nixpkgs.nixlore.dev>
References: <226693@nixpkgs.nixlore.dev> <226693.patch.c70dc0596b73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226693#discussion_r1171025866
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -107,72 +107,72 @@ in
> [...]
> 
> -      bantime-increment.formula = mkOption {
> -        default = "ban.Time * (1<<(ban.Count if ban.Count<20 else 20)) * banFactor";
> -        type = types.str;
> +      bantime.formula = mkOption {
> +        default = null;
> +        type = types.nullOr types.str;
>          example = "ban.Time * math.exp(float(ban.Count+1)*banFactor)/math.exp(1*banFactor)";

Since the default is now `null`, I would replace the example with the most sensible value: `ban.Time * (1<<(ban.Count if ban.Count<20 else 20)) * banFactor` so people just have to copy-paste.
