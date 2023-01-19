From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoprism: 221102-905925b4d -> 221118-e58fee0fb
Date: Thu, 19 Jan 2023 15:20:26 +0000
Message-ID: <204521.rc1081423935@nixpkgs.nixlore.dev>
In-Reply-To: <204521.patch.7d1f7b6b09b4@nixpkgs.nixlore.dev>
References: <204521@nixpkgs.nixlore.dev> <204521.patch.7d1f7b6b09b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204521#discussion_r1081423935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoprism/frontend.nix b/pkgs/servers/photoprism/frontend.nix
> @@ -1,39 +1,20 @@
> [...]
> -    pushd frontend
> -    ln -s ${nodeDependencies}/lib/node_modules/photoprism/node_modules ./node_modules
> -    export PATH="${nodeDependencies}/lib/node_modules/photoprism/node_modules/.bin:$PATH"
> -    NODE_ENV=production npm run build
> -    popd
> -
> -    runHook postBuild
> +  postPatch = ''

This should really be preConfigure or preBuild
