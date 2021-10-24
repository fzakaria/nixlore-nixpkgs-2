From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: refactor the openldap module to make it safer and more versatile
Date: Sun, 24 Oct 2021 14:58:11 +0000
Message-ID: <141240.rc735130861@nixpkgs.nixlore.dev>
In-Reply-To: <141240.rc734001688@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev> <141240.rc734001688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240#discussion_r735130861
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -273,41 +288,34 @@ in {
> [...]
>          ${openldap}/bin/slaptest -u -F ${lib.escapeShellArg configDir}
>        '';
>        serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
>          ExecStart = lib.escapeShellArgs ([
> -          "${openldap}/libexec/slapd" "-u" cfg.user "-g" cfg.group "-F" configDir
> +          "${openldap}/libexec/slapd" "-d" "0" "-F" configDir

The issue is with starting dependencies - for example, if using kerberos with openldap as the backend. Then, kerberos will start too soon, and fail to come up because openldap is not accepting connections. I'm pretty sure that was the combination that caused problems last time, so I don't think this is possible right now.

That said, it would be good to have support for logs through journald. According to the documentation [here](https://www.openldap.org/doc/admin25/slapdconf2.html#Configuration%20Directives), OpenLDAP logs via syslog, which journald should support as a source ([doc](https://www.freedesktop.org/software/systemd/man/systemd-journald.service.html)). So it should be possible to configure OpenLDAP to send logs to journald anyway, without forcing it to log to stdout in foreground.
