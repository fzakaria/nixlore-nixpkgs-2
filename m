From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: 2.2.6 -> 2.4.0, fix build
Date: Thu, 23 Sep 2021 09:19:24 +0000
Message-ID: <138488.rc714616543@nixpkgs.nixlore.dev>
In-Reply-To: <138488.patch.f73f35b8c896@nixpkgs.nixlore.dev>
References: <138488@nixpkgs.nixlore.dev> <138488.patch.f73f35b8c896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138488#discussion_r714616543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/fishnet/default.nix b/pkgs/servers/fishnet/default.nix
> @@ -2,33 +2,34 @@
> [...]
> -  cargoSha256 = "1s37b0w1aav6gz399zncfp0zqh5sfy0zmabhl7n8p5cwlmlvnlsj";
> -
> -  preBuild = ''
> -    rmdir ./assets
> -    ln -snf ${assets}/${assets.relAssetsPath} ./assets
> +  postPatch = ''
> +    cp -v '${nnue}' 'Stockfish/src/${nnueFile}'
> +    cp -v '${nnue}' 'Fairy-Stockfish/src/${nnueFile}'

Why do we need the -v? It just spams the log with useless lines.
