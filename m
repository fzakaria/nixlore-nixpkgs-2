From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk.frameworks: cleanup, add missing frameworks, fix dependency structure
Date: Mon, 12 Apr 2021 18:12:25 +0000
Message-ID: <118906.rc611849771@nixpkgs.nixlore.dev>
In-Reply-To: <118906.rc611213569@nixpkgs.nixlore.dev>
References: <118906@nixpkgs.nixlore.dev> <118906.rc611213569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118906#discussion_r611849771
X-GitHub-Login: lukegb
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

Done, thanks!
