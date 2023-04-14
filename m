From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Fri, 14 Apr 2023 15:42:44 +0000
Message-ID: <212795.rc1166995508@nixpkgs.nixlore.dev>
In-Reply-To: <212795.patch.9d663f7fcd1f@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.patch.9d663f7fcd1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1166995508
X-GitHub-Login: ghost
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

```suggestion
```

Not needed here (see my other two suggestions).
