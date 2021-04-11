From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk.frameworks: cleanup, add missing frameworks, fix dependency structure
Date: Sun, 11 Apr 2021 16:34:11 +0000
Message-ID: <118906.rc611213569@nixpkgs.nixlore.dev>
In-Reply-To: <118906.patch.0a729b1b371e@nixpkgs.nixlore.dev>
References: <118906@nixpkgs.nixlore.dev> <118906.patch.0a729b1b371e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118906#discussion_r611213569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
> @@ -59,6 +59,55 @@ let
> [...]
> +    frameworkCheckHeaders = lib.optionals (checkHeaders ? ${framework.frameworkName}) checkHeaders.${framework.frameworkName};
> +  in stdenv.mkDerivation rec {
> +    name = "apple-framework-${framework.frameworkName}";
> +
> +    propagatedBuildInputs = [ framework ] ++ builtins.attrValues frameworkExtraInputs;
> +
> +    dontUnpack = true;
> +    buildPhase = "true";

```suggestion
    dontBuild = true;
```
