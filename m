From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbus-python: cap MACOSX_DEPLOYMENT_TARGET at 10.16
Date: Wed, 19 May 2021 21:48:04 +0000
Message-ID: <123728.rc635606759@nixpkgs.nixlore.dev>
In-Reply-To: <123728.patch.80d08aeb63ef@nixpkgs.nixlore.dev>
References: <123728@nixpkgs.nixlore.dev> <123728.patch.80d08aeb63ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123728#discussion_r635606759
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbus/default.nix b/pkgs/development/python-modules/dbus/default.nix
> @@ -19,6 +19,10 @@ buildPythonPackage rec {
>  
>    disabled = isPyPy;
>  
> +  preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''

prevent mass linux rebuild
```suggestion
  preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11" && stdenv.isDarwin) ''
```
