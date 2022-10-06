From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 06 Oct 2022 11:46:39 +0000
Message-ID: <189539.rc988931452@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc988741364@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc988741364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r988931452
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -275,6 +275,51 @@ mkYarnPackage rec {
>    - The `echo 9` steps comes from this answer: <https://stackoverflow.com/a/49139496>
>    - Exporting the headers in `npm_config_nodedir` comes from this issue: <https://github.com/nodejs/node-gyp/issues/1191#issuecomment-301243919>
> 
> +### buildNpmPackage {#javascript-buildNpmPackage}
> +
> +`buildNpmPackage` allows you to package npm-based projects in Nixpkgs without the use of an auto-generated dependencies file ([node2nix](#javascript-node2nix)):
> +
> +```nix

> This could also use an introduction

Something like "This how one would package [Flood](https://github.com/jesec/flood/tree/v4.7.0)"? Not really sure what else could go in an intro for an example.

> The example is fairly long and the information specific to this function amounts to ~5 lines.

I don't think this is a long example compared to the others in the manual, but agreed. I'll probably go back and try to pick a package that doesn't require things like `NODE_OPTIONS` to cut down on the needed explanations.

> I'm nagging about it because if you drop a JS developer fresh into Nix, they won't know what to do with this.

I mean, `npmBuildScript` and `npmPackFlagsArray` are at least self-explanatory - which others aren't (except for `NODE_OPTIONS`)?
