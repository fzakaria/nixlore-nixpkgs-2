From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildNpmPackage: patch npm to work around various roadblocks
Date: Tue, 03 Jan 2023 13:18:30 +0000
Message-ID: <206477.rc1060577156@nixpkgs.nixlore.dev>
In-Reply-To: <206477.rc1058695342@nixpkgs.nixlore.dev>
References: <206477@nixpkgs.nixlore.dev> <206477.rc1058695342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206477#discussion_r1060577156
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

Inline is fine with me, as long as it's somewhere :)
