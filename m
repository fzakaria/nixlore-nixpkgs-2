From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: buildPythonPackage: perform tests in separate derivation
Date: Sat, 13 Jun 2020 14:52:00 +0000
Message-ID: <90240.rc439744890@nixpkgs.nixlore.dev>
In-Reply-To: <90240.patch.19d6066e8ed5@nixpkgs.nixlore.dev>
References: <90240@nixpkgs.nixlore.dev> <90240.patch.19d6066e8ed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90240#discussion_r439744890
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -163,15 +157,42 @@ let
>    # Python packages built through cross-compilation are always for the host platform.
>    disallowedReferences = lib.optionals (python.stdenv.hostPlatform != python.stdenv.buildPlatform) [ python.pythonForBuild ];
>  
> +  passthru = passthru // {
> +    tests.installation = stdenv.mkDerivation {

maybe better to include the whole `self` here `stdenv.mkDerivatoin (self // {... })`
