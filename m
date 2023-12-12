From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Tue, 12 Dec 2023 11:32:46 +0000
Message-ID: <167670.rc1423863853@nixpkgs.nixlore.dev>
In-Reply-To: <167670.patch.5ebb78d9522c@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.patch.5ebb78d9522c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r1423863853
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/checkpoint-build.section.md b/doc/build-helpers/special/checkpoint-build.section.md
> @@ -0,0 +1,26 @@
> [...]
> +    *   changedVBox = pkgs.virtualbox.overrideAttrs (old: {
> +    *      src = path/to/vbox/sources;
> +    *   }
> +    * - use `mkCheckpointedBuild changedVBox buildOutput`
> +    * enjoy shorter build times
> +
> +As Nix has no builtin support for the detection of the previous built derivation, a base version needs to be declared.
> +To create the outputs later used as base version for checkpoint builds, the function `pkgs.checkpointBuildTools.prepareCheckpointBuild` is used.

From this point the text appears to repeat what was already described in the steps above.

Perhaps you could instead
- Add a complete, "integrated" example
- Add function reference docs. We could use the tooling we have for `lib`.
