From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Wed, 04 Jan 2023 14:21:49 +0000
Message-ID: <201907.rc1061531577@nixpkgs.nixlore.dev>
In-Reply-To: <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev> <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#discussion_r1061531577
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -188,46 +194,74 @@ in
> [...]
> +              }
> +            };
> +            dovecot = {
> +              settings = {
> +                # block IPs which failed to log-in
> +                # aggressive mode add blocking for aborted connections
> +                filter = "dovecot[mode=aggressive]";
> +                maxretry = 3

```suggestion
                maxretry = 3;
```
