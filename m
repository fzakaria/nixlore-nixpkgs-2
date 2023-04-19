From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fail2ban: update bantime options
Date: Wed, 19 Apr 2023 14:45:04 +0000
Message-ID: <226693.rc1171454773@nixpkgs.nixlore.dev>
In-Reply-To: <226693.patch.c70dc0596b73@nixpkgs.nixlore.dev>
References: <226693@nixpkgs.nixlore.dev> <226693.patch.c70dc0596b73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226693#discussion_r1171454773
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -309,16 +317,14 @@ in
> [...]
> -        bantime.maxtime      = ${cfg.bantime-increment.maxtime}
> -        bantime.factor       = ${cfg.bantime-increment.factor}
> -        bantime.formula      = ${cfg.bantime-increment.formula}
> -        bantime.multipliers  = ${cfg.bantime-increment.multipliers}
> -        bantime.overalljails = ${boolToString cfg.bantime-increment.overalljails}
> -      ''}
>        # Miscellaneous options
> +      ${optionalString cfg.bantime-increment.enable "bantime.increment = true"}

We should either let the NixOS module do something smart, options written only if `cfg.bantime-increment.enable` is true (like it was before):

```suggestion
    ${optionalString cfg.bantime-increment.enable ''
      bantime.increment = true
      # other options here
    ''
```

or we let the user decide entirely:

```suggestion
      bantime.increment = ${boolToString cfg.bantime-increment.enable}
```
