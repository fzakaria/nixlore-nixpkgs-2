From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: refactor the openldap module to make it safer and more versatile
Date: Thu, 21 Oct 2021 19:54:42 +0000
Message-ID: <141240.rc734001688@nixpkgs.nixlore.dev>
In-Reply-To: <141240.patch.bcac8b045cac@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev> <141240.patch.bcac8b045cac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240#discussion_r734001688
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

IIRC, `forking` service type has the advantage that the service can fork after binding sockets. This means that systemd knows when the service is properly up, and can start accepting connections. With foreground services, systemd assumes the service is immediately up, which can cause problems if dependencies are started too early (they then error when trying to connect to the socket).

I'm not sure if this is the case with openldap as well, but unless you've tested that this is stable with dependencies, I'd leave this as-is.
