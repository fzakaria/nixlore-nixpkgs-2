From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sun, 04 Sep 2022 04:46:39 +0000
Message-ID: <189539.rc962249569@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962186039@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962186039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962249569
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/default.nix b/pkgs/build-support/node/build-npm-package/hooks/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  npmConfigHook = callPackage
> +    ({ stdenv }:
> +      makeSetupHook
> +        {
> +          name = "npm-config-hook";
> +          deps = [ nodejs ];
> +          substitutions = {
> +            nodeSrc = stdenv.mkDerivation {

I switched to `srcOnly` -- I still want to confirm what you meant, though. :)
