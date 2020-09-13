From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 13 Sep 2020 13:45:06 +0000
Message-ID: <94610.rc487531463@nixpkgs.nixlore.dev>
In-Reply-To: <94610.rc471779994@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.rc471779994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r487531463
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -244,57 +356,156 @@ in
> [...]
> -    };
> -
> -    users.users.openldap =
> -      { name = cfg.user;
> -        group = cfg.group;
> -        uid = config.ids.uids.openldap;
> +      serviceConfig = {
> +        ExecStart = lib.concatStringsSep " " [

Done.
