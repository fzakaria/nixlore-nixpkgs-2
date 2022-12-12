From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage: patch npm to always use bundled node-gyp
Date: Mon, 12 Dec 2022 19:05:11 +0000
Message-ID: <205232.rc1046263154@nixpkgs.nixlore.dev>
In-Reply-To: <205232.rc1044034600@nixpkgs.nixlore.dev>
References: <205232@nixpkgs.nixlore.dev> <205232.rc1044034600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205232#discussion_r1046263154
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

This one has only seen one change that would affect a patch with 3 line context, and it was to add a comma: https://github.com/npm/cli/blame/latest/node_modules/%40npmcli/node-gyp/lib/index.js

This one has also only had one recent change that would directly affect a patch (that I see) but they've been refactoring it and such between npm releases, so it is more likely to need minor changes to a patch with 3 lines context: https://github.com/npm/cli/blame/latest/node_modules/%40npmcli/run-script/lib/set-path.js
