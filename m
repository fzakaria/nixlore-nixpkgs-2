From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.simpleitk: init at 2.2.1
Date: Fri, 24 Mar 2023 18:28:59 +0000
Message-ID: <222582.rc1147931730@nixpkgs.nixlore.dev>
In-Reply-To: <222582.rc1147890924@nixpkgs.nixlore.dev>
References: <222582@nixpkgs.nixlore.dev> <222582.rc1147890924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222582#discussion_r1147931730
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/simpleitk/default.nix b/pkgs/development/libraries/simpleitk/default.nix
> @@ -4,12 +4,10 @@ stdenv.mkDerivation rec {
>    pname = "simpleitk";
>    version = "2.2.1";
>  
> -  outputs = [ "out" "dev" ];
> -

CMake builds rely on package configuration (`.cmake`) files in their dependencies, and with a `dev` output the resulting SimpleITK package configuration file tells depending packages to expect shared libraries in the `/nix/store/xxxxx-simpleitk-dev`, which is wrong.
