From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyside6: cleanup, fix build on darwin
Date: Fri, 12 May 2023 00:45:09 +0000
Message-ID: <231325.rc1191804475@nixpkgs.nixlore.dev>
In-Reply-To: <231325.patch.54d9d20dc9fa@nixpkgs.nixlore.dev>
References: <231325@nixpkgs.nixlore.dev> <231325.patch.54d9d20dc9fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231325#discussion_r1191804475
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
> @@ -15,7 +16,7 @@ stdenv.mkDerivation rec {
>  
>    sourceRoot = "pyside-setup-everywhere-src-${lib.versions.majorMinor version}/sources/${pname}";
>  
> -  postPatch = ''
> +  postPatch = lib.optionalString stdenv.isLinux ''

Might be worth adding a comment that currently the optional modules are broken on macOS
