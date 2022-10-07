From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Fri, 07 Oct 2022 19:15:58 +0000
Message-ID: <189539.rc990434397@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc988730392@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc988730392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r990434397
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -275,6 +275,51 @@ mkYarnPackage rec {
> [...]
> +
> +* `npmDepsHash`: The output hash of the dependencies for this project. Can be calculated in advance with `prefetch-npm-deps`.
> +* `makeCacheWritable`: Whether to make the cache writable prior to installing dependencies. Don't set this unless npm tries to write to the cache directory, as it can slow down the build.
> +* `npmBuildScript`: The script to run to build the project. Defaults to `build`.
> +* `npmFlagsArray`: Flags to pass to all npm commands.
> +* `npmInstallFlagsArray`: Flags to pass to `npm ci`.
> +* `npmBuildFlagsArray`: Flags to pass to `npm run ${npmBuildScript}`.
> +* `npmPackFlagsArray`: Flags to pass to `npm pack`.

It should definitely _not_ have the `Array` suffix, so it should be just `npmPackFlags`, etc. While `configureFlagsArray` and co. do exist, those are conventionally _bash_ variables and not Nix variables, you need to run `configureFlagsArray+=( ... )` in the build script to append elements to those. `configureFlagsArray` was [originally introduced](0b7e25616262410d35a96d3bdf39a6c204467470) because `configureFlags` (the Nix variable) doesn't allow passing arguments with spaces in them, since it just gets turned into an environment variable using `toString`, which merely concatenates with `" "`'s, without handling escaping at all.

This is legacy however, we can do much better with a new function: Don't just pass these arguments to the `mkDerivation` function as-is, instead escape them properly with `npmPackFlags = lib.escapeShellArgs npmPackFlags`, then read it into a bash array from the builder using `eval "npmPackFlags=($npmPackFlags)"`. Doing this will propagate strings from a Nix list to a bash array as-is, without any escaping issues. See [this PR](https://github.com/NixOS/nixpkgs/pull/164662) for an example.
