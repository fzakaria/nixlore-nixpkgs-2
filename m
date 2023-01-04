From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Wed, 04 Jan 2023 14:20:29 +0000
Message-ID: <201907.rc1061530316@nixpkgs.nixlore.dev>
In-Reply-To: <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev> <201907.patch.208ee8b2e23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#discussion_r1061530316
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -188,46 +194,74 @@ in
> [...]
> +      daemonSettings = mkOption {
> +        default = {
> +          Definition = {
> +            logtarget = "SYSLOG";
> +            socket = "/run/fail2ban/fail2ban.sock";
> +            pidfile = "/run/fail2ban/fail2ban.pid";
> +            dbfile = "/var/lib/fail2ban/fail2ban.sqlite3";
> +          };

This should probably be more granular, i.e.
```nix
config = {
  services.fail2ban.daemonSettings.Definition = {
    logtarget = mkDefault "SYSLOG";
    # ...
  };
};
```
and leave this as a `defaultText` for informational purposes.
