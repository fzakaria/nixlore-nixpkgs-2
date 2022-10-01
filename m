From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Sat, 01 Oct 2022 21:45:41 +0000
Message-ID: <184511.rc985148112@nixpkgs.nixlore.dev>
In-Reply-To: <184511.patch.33dc705bd578@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev> <184511.patch.33dc705bd578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#discussion_r985148112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,247 @@
> [...]
> +  browsers-linux = let
> +    fontconfig = makeFontsConf {
> +      fontDirectories = [];
> +    };
> +  in runCommand "playwright-browsers" {
> +    nativeBuildInputs = [
> +      makeWrapper
> +      pkgs.jq # We want jq and not pythonPackages.jq

Please change that to an inherit where callPackage is used to not use pkgs in inputs.
