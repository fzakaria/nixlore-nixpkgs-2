From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] php: various fixes
Date: Tue, 02 Mar 2021 08:23:23 +0000
Message-ID: <114592.rc585350895@nixpkgs.nixlore.dev>
In-Reply-To: <114592.rc585344291@nixpkgs.nixlore.dev>
References: <114592@nixpkgs.nixlore.dev> <114592.rc585344291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114592#discussion_r585350895
X-GitHub-Login: etu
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

Good point! Fixed in 1216baa :slightly_smiling_face:
