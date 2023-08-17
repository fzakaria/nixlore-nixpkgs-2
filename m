From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/trivial-builders: improvements
Date: Thu, 17 Aug 2023 13:33:18 +0000
Message-ID: <249721.rc1297229953@nixpkgs.nixlore.dev>
In-Reply-To: <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
References: <249721@nixpkgs.nixlore.dev> <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249721#discussion_r1297229953
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -31,34 +46,53 @@ An example of using `runCommand` is provided below.
> [...]
> +* `executable` is an optional boolean flag indicating if the output file should be executable. It is `false` by default.
> +* `destination` is an optional relative path to be appended to the store path when adding the file to the Nix store.
> +* `checkPhase` is an optional script that can be run to verify the output file. It is empty by default and is typically used to perform syntax checks.
> +* `allowSubstitutes` is an optional boolean flag indicating if the derivation can be substituted for a remote build.
> +  It is `false` by default.
> +* `preferLocalBuild` is an optional boolean flag indicating a preference for the derivation to be built locally instead of with a remote builder.
> +  It is `true` by default.
> +* `meta` is an attribute set which is passed through and corresponds to the `meta` argument for `stdenv.mkDerivation`.

```suggestion
* `meta` is an attribute set which is passed through to the `meta` attribute for `stdenv.mkDerivation`, while adding `meta.mainProgram` if appropriate
```

Also link to `mainProgram` reference
