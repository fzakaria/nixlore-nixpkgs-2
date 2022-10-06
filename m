From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 06 Oct 2022 11:36:33 +0000
Message-ID: <189539.rc988922712@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc988730392@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc988730392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r988922712
X-GitHub-Login: winterqt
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

> Is this encoding types in attribute names? If so, please let's not.

I did this because other similar arguments (`cmakeFlagsArray` for example) do the same.

> Annotate the types explicitly instead

How do you suggest doing that in the docs? Just say "an array of flags ..." or something? (They're already "annotated" in the code as a default parameter.)

Unfortunately, because we don't have structured attributes, users can pass both a string and an array to this argument, and it'll work all the same, so IMO the extra suffix doesn't hurt for that reason, but I see what you mean.

> We don't have a convention in the manuals yet, but I think it's good taste to use a definition list for parameters, because it represents the semantics correctly and also allows to take care of how we display it independently of contents.

(Are you saying what I'm doing is this?)
