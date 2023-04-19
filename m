From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fail2ban: update bantime options
Date: Wed, 19 Apr 2023 14:03:20 +0000
Message-ID: <226693.rc1171395343@nixpkgs.nixlore.dev>
In-Reply-To: <226693.rc1171029279@nixpkgs.nixlore.dev>
References: <226693@nixpkgs.nixlore.dev> <226693.rc1171029279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226693#discussion_r1171395343
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -107,72 +107,72 @@ in
> [...]
>            always used last multiplier (64 in example), for factor '1' and original ban time 600 - 10.6 hours
>          '';
>        };
> 
> -      bantime-increment.overalljails = mkOption {
> +      bantime.overalljails = mkOption {
>          default = false;
>          type = types.bool;

It is not specific to `bool`, defaulting to `null` means "by default, let the upstream project decide".

Moreover, you never know how the upstream project is going to evolve. Maybe in the future the option could be changed from a boolean to an enum (e.g.: `true`, `false` or `auto`) with different default (e.g.: `auto`). There is no benefit to couple the NixOS module to the upstream project in that case.
