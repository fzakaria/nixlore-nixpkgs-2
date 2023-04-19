From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fail2ban: update bantime options
Date: Wed, 19 Apr 2023 09:46:05 +0000
Message-ID: <226693.rc1171096602@nixpkgs.nixlore.dev>
In-Reply-To: <226693.rc1171031885@nixpkgs.nixlore.dev>
References: <226693@nixpkgs.nixlore.dev> <226693.rc1171031885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226693#discussion_r1171096602
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -254,7 +254,25 @@ in
> [...]
> +    (mkRenamedOptionModule [ "services" "fail2ban" "bantime-increment" "rndtime" ] [ "services" "fail2ban" "bantime" "rndtime" ])
> +    (mkRenamedOptionModule [ "services" "fail2ban" "bantime-increment" "maxtime" ] [ "services" "fail2ban" "bantime" "maxtime" ])
> +    (mkRenamedOptionModule [ "services" "fail2ban" "bantime-increment" "factor" ] [ "services" "fail2ban" "bantime" "factor" ])
> +    (mkRenamedOptionModule [ "services" "fail2ban" "bantime-increment" "formula" ] [ "services" "fail2ban" "bantime" "formula" ])
> +    (mkRenamedOptionModule [ "services" "fail2ban" "bantime-increment" "multipliers" ] [ "services" "fail2ban" "bantime" "multipliers" ])
> +    (mkRenamedOptionModule [ "services" "fail2ban" "bantime-increment" "overalljails" ] [ "services" "fail2ban" "bantime" "overalljails" ])
> +  ];
> +

These options/settings are specific to the ban increment or [prolongation](https://github.com/NixOS/nixpkgs/issues/226631#issuecomment-1511367610) so I guess the more meaningful names would be `bantime-increment` or `bantime-prolongation`. Since the upstream project uses the term increment, I would keep it as it is.
