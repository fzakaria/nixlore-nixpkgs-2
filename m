From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Mon, 19 Dec 2022 17:41:32 +0000
Message-ID: <167670.rc1052470693@nixpkgs.nixlore.dev>
In-Reply-To: <167670.rc1052305425@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.rc1052305425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r1052470693
X-GitHub-Login: messemar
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

> The other primary difference between the two is that the Haskell approach only exports the dist/build directory and not the entire directory, for efficiency reasons (since there is no benefit in reusing other build products)

The export of the entire directory is essential in my use case, as some projects like the Linux Kernel  does not have a build directory, where all the build outputs are stored.

But yes, if there is a chance for unification, we should try it.
