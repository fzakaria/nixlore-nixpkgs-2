From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: refactor the openldap module to make it safer and more versatile
Date: Thu, 21 Oct 2021 22:21:03 +0000
Message-ID: <141240.rc734084344@nixpkgs.nixlore.dev>
In-Reply-To: <141240.rc734027742@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev> <141240.rc734027742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240#discussion_r734084344
X-GitHub-Login: aanderse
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

It depends... when an application manages its own configuration we often call that "state" in NixOS land.

This module allows either the application or NixOS to manage the configuration (and maybe both?)

One argument for using `StateDirectory` is that the ownership allows you to run the application as non root entirely - `ConfigurationDirectory` does not allow this.

Good points on both side.
