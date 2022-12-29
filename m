From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildNpmPackage: patch npm to work around various roadblocks
Date: Thu, 29 Dec 2022 02:26:43 +0000
Message-ID: <206477.rc1058695342@nixpkgs.nixlore.dev>
In-Reply-To: <206477.r1232132027@nixpkgs.nixlore.dev>
References: <206477@nixpkgs.nixlore.dev> <206477.r1232132027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206477#discussion_r1058695342
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/npm.patch b/pkgs/build-support/node/build-npm-package/npm.patch
> @@ -0,0 +1,83 @@
> [...]
> +--- a/lib/node_modules/npm/node_modules/@npmcli/run-script/lib/set-path.js
> ++++ b/lib/node_modules/npm/node_modules/@npmcli/run-script/lib/set-path.js
> +@@ -12,7 +12,7 @@ const setPATH = (projectPath, binPaths, env) => {
> +     .reduce((set, p) => set.concat(p.filter(concatted => !set.includes(concatted))), [])
> +     .join(delimiter)
> + 
> +-  const pathArr = []
> ++  const pathArr = [nodeGypPath, PATH]

Maybe add a comment explaining that this ensures Node's built-in node-gyp is at the front of the `PATH` (to prevent packages overriding it with their own node-gyp dep, presumably)

The comment can be front matter at the top of the patch file
