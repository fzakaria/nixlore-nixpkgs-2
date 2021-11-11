From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for cross compiling to ESP MCUs
Date: Thu, 11 Nov 2021 13:35:48 +0000
Message-ID: <144452.rc747504101@nixpkgs.nixlore.dev>
In-Reply-To: <144452.rc742104625@nixpkgs.nixlore.dev>
References: <144452@nixpkgs.nixlore.dev> <144452.rc742104625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144452#discussion_r747504101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/xtensa/newlib.nix b/pkgs/development/misc/xtensa/newlib.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, texinfo, flex, bison, fetchFromGitHub, crossLibcStdenv, buildPackages, espressifXtensaOverlays }:
> +
> +crossLibcStdenv.mkDerivation {
> +  name = "newlib";

Every mkDerivation should have pname+version so that at some point we can rely on this. Maybe set the version to ``custom-esp2020r3``?
