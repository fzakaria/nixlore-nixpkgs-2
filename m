From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Mon, 05 Sep 2022 18:14:28 +0000
Message-ID: <189539.rc963080525@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962186637@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962186637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r963080525
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, ...
> +} @ args:
> +
> +assert npmDepsHash != "";
> +
> +let
> +  npmDeps = fetchNpmDeps {
> +    inherit src srcs sourceRoot patches;

I just checked and it turns out it does. Should definitely switch to it so we don't need `patches`, `src` or `srcs`.

Current implementation also does not account for patches done dynamically in `postPatch` using `substituteInPlace`, which `srcOnly` fixes.
