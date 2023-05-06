From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Sat, 06 May 2023 14:57:51 +0000
Message-ID: <201907.rc1186708121@nixpkgs.nixlore.dev>
In-Reply-To: <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev> <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#discussion_r1186708121
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -194,60 +218,75 @@ in
> [...]
> +            Definition = {
> +              logtarget = "SYSLOG";
> +              socket = "/run/fail2ban/fail2ban.sock";
> +              pidfile = "/run/fail2ban/fail2ban.pid";
> +              dbfile = "/var/lib/fail2ban/fail2ban.sqlite3";
> +            };
> +          '''
>          '';

Oops, I went a bit too fast here:

```suggestion
        defaultText = literalExpression ''
          {
            Definition = {
              logtarget = "SYSLOG";
              socket = "/run/fail2ban/fail2ban.sock";
              pidfile = "/run/fail2ban/fail2ban.pid";
              dbfile = "/var/lib/fail2ban/fail2ban.sqlite3";
            };
          }
        '';
```

Note that this won't show up in the manual until https://github.com/NixOS/nixpkgs/pull/230353 is merged.
