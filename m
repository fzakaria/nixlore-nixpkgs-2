From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Mon, 19 Dec 2022 17:33:06 +0000
Message-ID: <167670.rc1052463414@nixpkgs.nixlore.dev>
In-Reply-To: <167670.rc1052305425@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.rc1052305425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r1052463414
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/incrementalBuild/default.nix b/pkgs/test/incrementalBuild/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +      patch -p1 < ${./hello-removeFile.patch}
> +    '';
> +  });
> +
> +  incrementalBuiltHelloWithRemovedFile = buildIncremental.mkIncrementalBuild patchedHelloRemoveFile baseHelloRemoveFileArtifacts;
> +in
> +stdenv.mkDerivation {
> +  name = "patched-hello-returns-correct-output";

RE: Haskell packages, you can compare and contrast this PR with my analogous Haskell-specific PR in https://github.com/NixOS/nixpkgs/pull/204020

The one main thing that would not work if you applied this to Haskell builds is that macOS builds would not correctly work.  The reason why is because of the linker work-around on macOS (and the Haskell PR disables the linker workaround when incremental builds are enabled)

I think other than that the two approaches could be unified.  The other primary difference between the two is that the Haskell approach only exports the `dist/build` directory and not the entire directory, for efficiency reasons (since there is no benefit in reusing other build products)
