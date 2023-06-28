From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: document dontNpmBuild option
Date: Wed, 28 Jun 2023 12:48:17 +0000
Message-ID: <230157.rc1245157583@nixpkgs.nixlore.dev>
In-Reply-To: <230157.patch.3a2cf5b3f572@nixpkgs.nixlore.dev>
References: <230157@nixpkgs.nixlore.dev> <230157.patch.3a2cf5b3f572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230157#discussion_r1245157583
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -196,6 +196,8 @@ buildNpmPackage rec {
>  * `npmDepsHash`: The output hash of the dependencies for this project. Can be calculated in advance with [`prefetch-npm-deps`](#javascript-buildNpmPackage-prefetch-npm-deps).
>  * `makeCacheWritable`: Whether to make the cache writable prior to installing dependencies. Don't set this unless npm tries to write to the cache directory, as it can slow down the build.
>  * `npmBuildScript`: The script to run to build the project. Defaults to `"build"`.
> +* `dontNpmBuild`: Option to disable running the build script. Set to `true` if the package does not have a build script. Defaults to `false`. Alternatively, setting `buildPhase` explicitly also disables this.
> +* `dontNpmInstall`: Option to disable running `npm install`. Defaults to `false`.

Apologies for taking so long to get back to this!

This looks good now, I'd just also mention setting `installPhase` will disable `npm install`

```suggestion
* `dontNpmBuild`: Option to disable running the build script. Set to `true` if the package does not have a build script. Defaults to `false`. Alternatively, setting `buildPhase` explicitly also disables this.
* `dontNpmInstall`: Option to disable running `npm install`. Defaults to `false`. Alternatively, setting `installPhase` explicitly also disables this.
```
