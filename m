From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popsicle: init at unstable-2021-12-20
Date: Fri, 31 Dec 2021 12:55:31 +0000
Message-ID: <152856.rc777000229@nixpkgs.nixlore.dev>
In-Reply-To: <152856.patch.d2e6d89ba704@nixpkgs.nixlore.dev>
References: <152856@nixpkgs.nixlore.dev> <152856.patch.d2e6d89ba704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152856#discussion_r777000229
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/popsicle/default.nix b/pkgs/tools/misc/popsicle/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, cairo
> +, pango
> +, atk
> +, gdk-pixbuf
> +, gtk3
> +}:
> +
> +stdenv.mkDerivation rec {

If you want to use the provided Makefile instead of rusts' own build steps it's cleaner to use `rustPlatform.buildRustPackage` and then further down setting 
```
  configurePhase = "configurePhase";
  buildPhase = "buildPhase";
  checkPhase = "checkPhase";
  installPhase = "installPhase";
```
to use the build steps (./configure; make, etc..) from stdenv.

e.g. see this https://sourcegraph.com/github.com/NixOS/nixpkgs/-/blob/pkgs/applications/blockchains/zcash/default.nix?subtree=true
