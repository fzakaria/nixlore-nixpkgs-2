From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] php: various fixes
Date: Tue, 02 Mar 2021 08:13:41 +0000
Message-ID: <114592.rc585344291@nixpkgs.nixlore.dev>
In-Reply-To: <114592.patch.1216baaee11d@nixpkgs.nixlore.dev>
References: <114592@nixpkgs.nixlore.dev> <114592.patch.1216baaee11d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114592#discussion_r585344291
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -22,7 +22,11 @@ let
> [...]
>    php = cfg.phpPackage.override { apacheHttpd = pkg; };
>  
> -  phpMajorVersion = lib.versions.major (lib.getVersion php);
> +  # If php version is version 8 or above it's just named libphp.so,
> +  # but for previous versions it's named: libphp7.so or libphp5.so
> +  phpMajorVersion = let
> +    majorVersion = lib.versions.major (lib.getVersion php);
> +  in (if majorVersion == "8" then "" else majorVersion);

Since this no longer represents the major version in all cases, maybe it should be renamed / restructured? I'm thinking it could be called `phpModuleName` and be prepended with `php`, so `php5`, `php7` or `php`, depending on the version. That would make it clearer what it's used for and make sure it's not used accidentally where the actual major version is expected.
