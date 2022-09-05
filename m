From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Mon, 05 Sep 2022 18:16:13 +0000
Message-ID: <189539.rc963081136@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r963081136
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +let
> +  npmDeps = fetchNpmDeps {
> +    inherit src srcs sourceRoot patches;
> +    name = "${name}-npm-deps";
> +    hash = npmDepsHash;
> +  };
> +
> +  # TODO: how do we expose these like Rust? `npmHooks`?

I think something like `npmPlatform` makes the most sense. That can have the hooks, `buildNpmPackage` and `fetchNpmDeps`.
