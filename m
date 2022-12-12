From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage: patch npm to always use bundled node-gyp
Date: Mon, 12 Dec 2022 18:34:02 +0000
Message-ID: <205232.rc1046231184@nixpkgs.nixlore.dev>
In-Reply-To: <205232.rc1046227617@nixpkgs.nixlore.dev>
References: <205232@nixpkgs.nixlore.dev> <205232.rc1046227617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205232#discussion_r1046231184
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -72,6 +72,7 @@ npmConfigHook() {
>      npm config set cache "$cachePath"
>      npm config set offline true
>      npm config set progress false
> +    npm config set node_gyp "$(dirname node)/../lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js"

Ah I found https://github.com/nodejs/node-gyp/blob/38f01fa57d10fdb3db7697121d957bc2e0e96508/docs/Force-npm-to-use-global-node-gyp.md but it says that it only works with npm v6 and older and links to an alternative document for 7+
