From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reportlab: drop tests on aarch64-darwin
Date: Fri, 16 Sep 2022 09:12:16 +0000
Message-ID: <191460.rc972815461@nixpkgs.nixlore.dev>
In-Reply-To: <191460.rc972807062@nixpkgs.nixlore.dev>
References: <191460@nixpkgs.nixlore.dev> <191460.rc972807062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191460#discussion_r972815461
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reportlab/default.nix b/pkgs/development/python-modules/reportlab/default.nix
> @@ -37,7 +38,8 @@ in buildPythonPackage rec {
>      rm tests/test_graphics_charts.py
>    '';
>  
> -  checkPhase = ''
> +  # Tests on aarch64-darwin suddenly started to complain about (expired?) certificates.
> +  checkPhase = lib.optionalString (stdenv.system != "aarch64-darwin")

OMG thanks, squashed.
