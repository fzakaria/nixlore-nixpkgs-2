From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Wed, 12 Oct 2022 17:40:40 +0000
Message-ID: <189539.rc993739406@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc990435692@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc990435692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r993739406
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

So make `npmConfigHook` a function that returns a hook? That's... pretty non-standard, and deviates from how users expect to be able to add hooks/pass parameters to them.

It's a good idea, but I'm not sure if it's the right solution here.
