From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Sun, 13 Aug 2023 19:47:36 +0000
Message-ID: <240498.rc1292846655@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1281758658@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1281758658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1292846655
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix b/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
> @@ -46,23 +88,87 @@ backendStdenv.mkDerivation {
> [...]
> +  # The out output leverages the same functionality which backs the `symlinkJoin` function in
> +  # Nixpkgs:
> +  # https://github.com/NixOS/nixpkgs/blob/d8b2a92df48f9b08d68b0132ce7adfbdbc1fbfac/pkgs/build-support/trivial-builders/default.nix#L510
> +  #
> +  # That should allow us to emulate "fat" default outputs without having to actually create them.
> +  #
> +  # It is important that this run after the autoPatchelfHook, otherwise the symlinks in out will reference libraries in lib, creating a circular dependency.
> +  postPhases = [ "postPatchelf" ];

`postPhases` is more rare than overriding `buildPhase` certainly. However, it's in the manual as something which can be set to add additional phases beyond the standard ones given to us. (Handy docs link: https://nixos.org/manual/nixpkgs/stable/#ssec-controlling-phases).

Since we need to run it after `patchelf`, which is itself run during an extremely late stage, it felt right to add a custom phase to do the join.
