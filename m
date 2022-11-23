From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkYarnPackage: fix meta
Date: Wed, 23 Nov 2022 09:34:13 +0000
Message-ID: <202328.rc1030210482@nixpkgs.nixlore.dev>
In-Reply-To: <202328.rc1029894116@nixpkgs.nixlore.dev>
References: <202328@nixpkgs.nixlore.dev> <202328.rc1029894116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202328#discussion_r1030210482
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -376,11 +376,11 @@ in rec {
> [...]
>        meta = {
>          inherit (nodejs.meta) platforms;
> -        description = packageJSON.description or "";
> -        homepage = packageJSON.homepage or "";
> -        version = packageJSON.version or "";
> -        license = if packageJSON ? license then getLicenseFromSpdxId packageJSON.license else "";
> -      } // (attrs.meta or {});
> +        inherit version;

Moved it to top-level
