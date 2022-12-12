From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage: patch npm to always use bundled node-gyp
Date: Mon, 12 Dec 2022 18:25:44 +0000
Message-ID: <205232.rc1046223505@nixpkgs.nixlore.dev>
In-Reply-To: <205232.rc1044034600@nixpkgs.nixlore.dev>
References: <205232@nixpkgs.nixlore.dev> <205232.rc1044034600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205232#discussion_r1046223505
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -37,12 +37,45 @@ let
> [...]
> +
> +      patchPhase = ''
> +        runHook prePatch
> +
> +        sed -i "s|const pathArr = \[\]|const pathArr = \[nodeGypPath\]; pathArr.push(PATH)|" ${setPath}
> +        sed -i "/pathArr.push(nodeGypPath, PATH)/d" ${setPath}
> +
> +        sed -i "s|node-gyp rebuild|$out/${npmNodeModules}/node-gyp/bin/node-gyp.js rebuild|" ${npmNodeModules}/@npmcli/node-gyp/lib/index.js

For that first line, is there any reason you can't just `sed -i "s|const pathArr = \[\]|const pathArr = \[nodeGypPath, PATH\]|" ${setPath}`?

Also would `substituteInPlace` be more readable than `sed` since it doesn't look like we're actually intending to use regex meta chars? Or do you think even a patch file would be stable enough to use?

Also one more thought:

Given `process.env` doesn't require importing anything, you can probably adjust the patching to depend on whether `NIX_NODE_GYP_PATH` is defined and use its value like:

```
substituteInPlace --replace 'const pathArr = []' 'const pathArr = process.env.NIX_NODE_GYP_PATH ? [nodeGypPath, PATH] : []'
substituteInPlace --replace 'pathArr.push(nodeGypPath, PATH)' '(process.env.NIX_NODE_GYP_PATH || pathArr.push(nogeGypPath, PATH))' ${setPath}
substituteInPlace --replace "'node-gyp rebuild'" '`${process.env.NIX_NODE_GYP_PATH || "node-gyp"} rebuild`' ${npmNodeModules}/@npmcli/node-gyp/lib/index.js
```

Then you would be able to apply this patch directly at the nodejs derivation (making it easier to use a patch file) and just set `NIX_NODE_GYP_PATH=@nodejs@/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js` from within `npmHooks.npmConfigHook` or something
