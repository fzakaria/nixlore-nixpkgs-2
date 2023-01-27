From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Fri, 27 Jan 2023 14:40:59 +0000
Message-ID: <212795.rc1089037712@nixpkgs.nixlore.dev>
In-Reply-To: <212795.rc1088911065@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.rc1088911065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1089037712
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
> @@ -21,7 +25,15 @@ buildPythonPackage rec {
> [...]
>    nativeBuildInputs = [ setuptools-scm ];
>  
> -  propagatedBuildInputs = [ semantic-version setuptools typing-extensions ];
> +  propagatedBuildInputs = [ semantic-version setuptools typing-extensions rustc cargo ];
> +
> +  setupHook = ./setuptools-rust-hook.sh;
> +  pyLibPrefix = python.libPrefix;
> +  cargoBuildTarget = "${targetPackages.rust.toRustTargetSpec targetPackages.stdenv.hostPlatform}";

Yeah... the string only complicates it here.
