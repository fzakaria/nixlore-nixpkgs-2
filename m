From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Fri, 07 Oct 2022 11:17:46 +0000
Message-ID: <189539.rc989976866@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc989789113@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc989789113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r989976866
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    inherit src srcs sourceRoot patches;
> +    name = "${name}-npm-deps";
> +    hash = npmDepsHash;
> +  };
> +
> +  inherit (npmHooks.override { inherit nodejs; }) npmConfigHook npmBuildHook npmInstallHook;
> +in
> +stdenv.mkDerivation (args // {

No, a C compiler is required for things like node-gyp.
