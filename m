From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: refactor the openldap module to make it safer and more versatile
Date: Sun, 24 Oct 2021 10:46:18 +0000
Message-ID: <141240.rc735098915@nixpkgs.nixlore.dev>
In-Reply-To: <141240.rc734001688@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev> <141240.rc734001688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240#discussion_r735098915
X-GitHub-Login: poscat0x04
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

> I'm not sure if this is the case with openldap as well

I've just checked the source code of OpenLDAP and confirmed that was indeed the case. But, I feel that the startup time is so small that we can practically get away with it. One big benefit of this change is that we can now use systemd-journald to manage the logs so I think this tradeoff is worth it.
