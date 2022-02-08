From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 5.4.3 + module
Date: Tue, 08 Feb 2022 11:16:38 +0000
Message-ID: <158586.rc801521625@nixpkgs.nixlore.dev>
In-Reply-To: <158586.patch.5977dda6b5f6@nixpkgs.nixlore.dev>
References: <158586@nixpkgs.nixlore.dev> <158586.patch.5977dda6b5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158586#discussion_r801521625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/snipe-it/composer-env.nix b/pkgs/servers/web-apps/snipe-it/composer-env.nix
> @@ -0,0 +1,239 @@
> [...]
> +{ stdenv, lib, writeTextFile, fetchurl, php, unzip, phpPackages }:
> +
> +let
> +  inherit (phpPackages) composer;
> +  buildZipPackage = { name, src }:
> +    stdenv.mkDerivation {
> +      inherit name src;
> +      buildInputs = [ unzip ];

```suggestion
      nativeBuildInputs = [ unzip ];
```

otherwise RIP cross compilation.
