From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNpmPackage: support makeWrapperArgs
Date: Mon, 02 Oct 2023 12:05:00 +0000
Message-ID: <258384.rc1342601555@nixpkgs.nixlore.dev>
In-Reply-To: <258384.patch.fc96f6d0fdac@nixpkgs.nixlore.dev>
References: <258384@nixpkgs.nixlore.dev> <258384.patch.fc96f6d0fdac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258384#discussion_r1342601555
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -204,6 +204,7 @@ buildNpmPackage rec {
>  * `npmBuildFlags`: Flags to pass to `npm run ${npmBuildScript}`.
>  * `npmPackFlags`: Flags to pass to `npm pack`.
>  * `npmPruneFlags`: Flags to pass to `npm prune`. Defaults to the value of `npmInstallFlags`.
> +* `makeWrapperArgs`: Flags to pass to `makeWrapper`, added to the node wrapper calling the generated `.js` scripts.

Maybe make it clearer this is only used for `bin`s defined in package.json?

```suggestion
* `makeWrapperArgs`: Flags to pass to `makeWrapper` when wrapping package-defined `bin` entrypoints with `node`.
```

I'm open to wording suggestions, since it's a bit early this morning for me to write scrutable documentation, but this is just a suggestion of what I'm thinking
