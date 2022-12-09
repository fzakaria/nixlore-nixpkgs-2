From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage: patch npm to always use bundled node-gyp
Date: Fri, 09 Dec 2022 02:34:11 +0000
Message-ID: <205232.rc1044034600@nixpkgs.nixlore.dev>
In-Reply-To: <205232.patch.1f0ddf23556a@nixpkgs.nixlore.dev>
References: <205232@nixpkgs.nixlore.dev> <205232.patch.1f0ddf23556a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205232#discussion_r1044034600
X-GitHub-Login: winterqt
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

TODO: explain what all of these do, the quirks associated, etc.

Until I write these comments, I leave you with this as a sneak peek:
https://user-images.githubusercontent.com/78392041/206611020-a57290e8-ac3d-4400-bac0-be08b3a0bf2c.png
