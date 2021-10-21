From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: refactor the openldap module to make it safer and more versatile
Date: Thu, 21 Oct 2021 20:36:16 +0000
Message-ID: <141240.rc734027742@nixpkgs.nixlore.dev>
In-Reply-To: <141240.patch.bcac8b045cac@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev> <141240.patch.bcac8b045cac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240#discussion_r734027742
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -273,41 +288,34 @@ in {
> [...]
>          ExecStart = lib.escapeShellArgs ([
> -          "${openldap}/libexec/slapd" "-u" cfg.user "-g" cfg.group "-F" configDir
> +          "${openldap}/libexec/slapd" "-d" "0" "-F" configDir
>            "-h" (lib.concatStringsSep " " cfg.urlList)
>          ]);
> -        Type = "forking";
> -        PIDFile = cfg.settings.attrs.olcPidFile;
> +        StateDirectory = [ "openldap/slapd.d" ] ++ additionalStateDirectories;

Can we use `ConfigurationDirectory` for the configuration? IMO it makes sense for it to be separate from the rest of the state.
