From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Wed, 13 Apr 2022 09:40:08 +0000
Message-ID: <167670.rc849287450@nixpkgs.nixlore.dev>
In-Reply-To: <167670.patch.6db96122047f@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.patch.6db96122047f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r849287450
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/incrementalBuild/default.nix b/pkgs/test/incrementalBuild/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +      mkdir -p $out
> +      cd $out
> +      ${rsync}/bin/rsync -cutU --chown=$USER:$USER --chmod=+w -r ${preparedHelloRemoveFileSrc}/* .
> +      patch -p1 < ${./hello-removeFile.patch}
> +    '';
> +  });
> +
> +  incrementalBuiltHelloWithRemovedFile = buildIncremental.mkIncrementalBuild patchedHelloRemoveFile baseHelloRemoveFile.incrementalBuildArtifacts;

Please check that the additional file is not present during the incremental `buildPhase`.

`hello` doesn't really suffer from this potential issue, because it doesn't seem to glob for source files, so you could either test another derivation that does scan its source directory (example: `cp *.md $out`) or you could override the `buildPhase` to fail when `find . -name additionalFile.c` succeeds.
