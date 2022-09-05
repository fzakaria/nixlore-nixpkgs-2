From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Mon, 05 Sep 2022 18:19:25 +0000
Message-ID: <189539.rc963082055@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r963082055
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  # TODO: how do we expose these like Rust? `npmHooks`?
> +  inherit (callPackage ./hooks { inherit nodejs; }) npmConfigHook npmBuildHook npmInstallHook;
> +in
> +stdenv.mkDerivation (args // {
> +  inherit npmDeps;
> +
> +  nativeBuildInputs = nativeBuildInputs ++ [ nodejs npmConfigHook npmBuildHook npmInstallHook ];
> +  buildInputs = buildInputs ++ [ nodejs ];

Why is `nodejs` in both `buildInputs` and `nativeBuildInputs`? Since `nodeHost` gets wrapped by absolute path in `installPhase` we shouldn't need it in `buildInputs` I don't think.

Also prefer this formatting so diffs are easier to read if we add/change an input:
```suggestion
  nativeBuildInputs = nativeBuildInputs ++ [
    nodejs
    npmConfigHook
    npmBuildHook
    npmInstallHook
  ];

  buildInputs = buildInputs ++ [
    nodejs
  ];
```
