From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 13 Sep 2020 14:09:10 +0000
Message-ID: <94610.rc487534078@nixpkgs.nixlore.dev>
In-Reply-To: <94610.rc471776378@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.rc471776378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r487534078
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -137,25 +238,36 @@ in
> [...]
>        logLevel = mkOption {
> -        type = types.str;
> -        default = "0";
> -        example = "acl trace";
> -        description = "The log level selector of slapd.";
> +        type = types.nullOr (types.listOf types.str);
> +        default = null;
> +        example = literalExample "[ \"acl\" \"trace\" ]";

Done, with `splitString`.
