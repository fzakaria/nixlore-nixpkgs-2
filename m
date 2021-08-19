From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diagrams: fix build
Date: Thu, 19 Aug 2021 06:57:53 +0000
Message-ID: <134734.rc691837655@nixpkgs.nixlore.dev>
In-Reply-To: <134734.rc691722644@nixpkgs.nixlore.dev>
References: <134734@nixpkgs.nixlore.dev> <134734.rc691722644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134734#discussion_r691837655
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
> @@ -27,15 +27,19 @@ buildPythonPackage rec {
> [...]
>    preConfigure = ''
>      patchShebangs autogen.sh
>      ./autogen.sh
>    '';
> 
> -  patches = [ ./build_poetry.patch ];
> +  patches = [
> +    # The build-system section is missing

For humans it's clear but `nixpkgs-hammering` could complain :wink:
