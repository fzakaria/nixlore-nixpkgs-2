From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nimpackages / buildNimPackage
Date: Sat, 11 Sep 2021 10:42:52 +0000
Message-ID: <136489.rc706596775@nixpkgs.nixlore.dev>
In-Reply-To: <136489.patch.45398d7b54d5@nixpkgs.nixlore.dev>
References: <136489@nixpkgs.nixlore.dev> <136489.patch.45398d7b54d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136489#discussion_r706596775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/build-nim-package/default.nix b/pkgs/development/nim-packages/build-nim-package/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +stdenv.mkDerivation (attrs // {
> +  inherit strictDeps;
> +  nativeBuildInputs = [ nim nim_builder ] ++ nativeBuildInputs;
> +
> +  configurePhase = if isNull configurePhase then ''
> +    runHook preConfigure
> +    find $NIX_BUILD_TOP -name .attrs.json

```suggestion
```
