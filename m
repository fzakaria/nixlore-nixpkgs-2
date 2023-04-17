From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Mon, 17 Apr 2023 09:46:25 +0000
Message-ID: <212795.rc1168442721@nixpkgs.nixlore.dev>
In-Reply-To: <212795.rc1166995508@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.rc1166995508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1168442721
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -160,6 +160,20 @@ in {
> [...]
> +        propagatedBuildInputs = [ setuptools-rust ];
> +        substitutions = {
> +          pyLibDir = "${python}/lib/${python.libPrefix}";
> +          cargoBuildTarget = rust.toRustTargetSpec stdenv.hostPlatform;
> +          cargoLinkerVar = lib.toUpper (
> +              builtins.replaceStrings ["-"] ["_"] (
> +                rust.toRustTarget stdenv.hostPlatform));
> +          targetLinker = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";

Thank you. Really good point.
