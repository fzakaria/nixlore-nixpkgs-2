From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Tue, 12 Dec 2023 10:42:27 +0000
Message-ID: <167670.rc1423808219@nixpkgs.nixlore.dev>
In-Reply-To: <167670.patch.a3e0a52de43d@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.patch.a3e0a52de43d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r1423808219
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/checkpoint-build.nix b/pkgs/build-support/checkpoint-build.nix
> @@ -0,0 +1,67 @@
> [...]
> +    '';
> +
> +    # After the build the build directory is copied again
> +    # to get the output files.
> +    # We copy the complete build folder, to take care for
> +    # Build tools, building in the source directory, instead of
> +    # having a build root directory, e.G the Linux kernel.
> +    installPhase = ''

You could also run the preInstall and postInstall hooks here? Or maybe other hooks in case you don't want to re-use these names. Something like `preCheckpointInstall` to make this extensible.
