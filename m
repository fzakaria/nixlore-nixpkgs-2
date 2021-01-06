From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python38Packages.cffi: fix tests
Date: Wed, 06 Jan 2021 12:35:06 +0000
Message-ID: <108531.rc552564773@nixpkgs.nixlore.dev>
In-Reply-To: <108531.patch.34f3733cd4de@nixpkgs.nixlore.dev>
References: <108531@nixpkgs.nixlore.dev> <108531.patch.34f3733cd4de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108531#discussion_r552564773
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -33,12 +33,32 @@ if isPyPy then null else buildPythonPackage rec {
>      "-Wno-unused-command-line-argument -Wno-unreachable-code";
>  
>    doCheck = !stdenv.hostPlatform.isMusl && !stdenv.isDarwin; # TODO: Investigate
> -  checkPhase = ''
> -    py.test -k "not test_char_pointer_conversion"
> -  '';
> +  disabledTests = [
> +    # unix gets mistaken as windows because find_library returns None

The test diagnostics could be better, but the fact that `find_library('c')` returns None and the test falls through to the Windows case indicates that find_library is broken.
