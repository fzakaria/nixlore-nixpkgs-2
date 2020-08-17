From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Mon, 17 Aug 2020 21:09:14 +0000
Message-ID: <94610.rc471776378@nixpkgs.nixlore.dev>
In-Reply-To: <94610.patch.db5bb4e26bb1@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.patch.db5bb4e26bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r471776378
X-GitHub-Login: infinisil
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

This looks backwards incompatible, but you could use `types.coercedTo types.str (<function to change "acl trace" to ["acl" "trace"]>) (types.listOf types.str)`
