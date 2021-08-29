From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: init at 0.13.0
Date: Sun, 29 Aug 2021 19:34:27 +0000
Message-ID: <136103.rc698060534@nixpkgs.nixlore.dev>
In-Reply-To: <136103.rc698035881@nixpkgs.nixlore.dev>
References: <136103@nixpkgs.nixlore.dev> <136103.rc698035881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136103#discussion_r698060534
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/build2/default.nix b/pkgs/development/tools/build-managers/build2/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +let
> +  version = "0.13.0";
> +in
> +stdenv.mkDerivation {
> +  pname = "build2";
> +  inherit version;
> +
> +  src = fetchurl {

This tarball is an amalgamation which vendors the dependencies (libbutl, libpkgconf) and bootstraps the build2 toolchain. IMO this should only be used as a bootstrap derivation for the final build2 and enforced with disallowedReferences.

Also, it looks like this is installing bdep and bpkg to the same prefix - as they are standalone tools, they should probably be in separate derivations. Nixpkgs will only need to use build2 internally, so this will reduce build closure size.
