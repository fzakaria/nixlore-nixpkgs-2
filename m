From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: transform into overridable scope and extract generic interface
Date: Mon, 28 Aug 2023 22:20:18 +0000
Message-ID: <250626.rc1308014064@nixpkgs.nixlore.dev>
In-Reply-To: <250626.rc1307742224@nixpkgs.nixlore.dev>
References: <250626@nixpkgs.nixlore.dev> <250626.rc1307742224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250626#discussion_r1308014064
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -2,79 +2,20 @@
> [...]
> -, libfaketime, asymptote, biber-ms, makeFontsConf
> -, useFixedHashes ? true
> +{ lib
> +, makeScopeWithSplicing', pkgsBuildBuild, pkgsBuildHost, pkgsBuildTarget, pkgsHostHost, pkgsHostTarget
>  , recurseIntoAttrs
> +, fetchurl, runCommand
> +, ghostscript_headless, harfbuzz
> +, tlpdb, tlpdbxzHash, src, version, mirrors, useFixedHashes ? true, fixedHashes ? {}

> (Further thought: tlpdbxz can be a single fetchurl, making tlpdbxzHash and mirrors redundant. And we could put binversion in the passthru of the source fetchurl, saving another argument.)

I think extracting the mirror from the `tlpdbxz` derivation is somehow unexpected (and explodes if you override it with a local file), so I'd rather pass the mirror in separately even though extracting the url from the derivation should usually do the right thing and save an argument. Minimizing the number of arguments shouldn't isn't really a goal, having a simple and intuitive interface is. Piggy-backing optional stuff such as version numbers onto the derivations is fine though.

> Hence the starting point should be your code, and a passthru function withRepos? With an implicit override behaviour, from left to right, each new repo can overwrite a previous package. And there could be an attribute extraRepos too from the start.

Do I understand correctly that you want the interface to be something like
```
texlive.combined.scheme-minimal.withRepos ( { ... } ).withPackages ( p: [ ... ] )
```
?
This sounds nice for the user, but a little annoying to implement: if we want `withRepos` to essentially `texlive.override { extraRepos = ... }`, it needs “outside access“ to texlive as the override is not available inside the scope. This means that it can be only added as a kind of wrapper and we need to make sure that every externally accessible way to produce a texlive environment adds this modifier to ensure a consistent user interface. At the same time, internal code cannot use these modifiers as they are not applied yet. It should be possible, but it probably involves a lot of spaghetti wrapper code, especially if combined with the other modifiers.

Just allowing to use `.override` before combining would be a lot simpler.
