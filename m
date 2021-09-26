From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hedgedoc: fix hash
Date: Sun, 26 Sep 2021 01:15:25 +0000
Message-ID: <139489.rc716120059@nixpkgs.nixlore.dev>
In-Reply-To: <139489.patch.46c98ae1327b@nixpkgs.nixlore.dev>
References: <139489@nixpkgs.nixlore.dev> <139489.patch.46c98ae1327b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139489#discussion_r716120059
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
> @@ -33,7 +33,7 @@ const { execFileSync } = require('child_process')
>  
>  function prefetchgit(url, rev) {
>    return JSON.parse(
> -    execFileSync("nix-prefetch-git", ["--rev", rev, url], {
> +    execFileSync("nix-prefetch-git", ["--rev", rev, url, "--fetch-submodules"], {

In case others are wondering.
fetching submodules by default is quite slow, this is why on nix that behavior has been reverted.
So I initially wondered what impact this change would have.
it seems that in the entire nixpkgs, the only yarn.nix file having  fetchgit is hedgedoc
```
fd 'yarn\.nix' | xargs rg 'fetchgit'
```
so I think this change won't have an impact nixpkgs.
