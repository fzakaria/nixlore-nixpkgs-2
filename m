From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasura: 2.0.7 -> 2.0.9
Date: Tue, 26 Oct 2021 20:17:18 +0000
Message-ID: <139621.c952290647@nixpkgs.nixlore.dev>
In-Reply-To: <139621@nixpkgs.nixlore.dev>
References: <139621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139621#issuecomment-952290647
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zarybnicky https://gist.github.com/datakurre/8ed08e74881b62ae92a393e6e34cebf5

CDN version fix is not necessary if assets are made available and HASURA_GRAPHQL_CONSOLE_ASSETS_DIR set for graphql-engine. Also hasura console command can serve local assets instead of CDN assets.

Ugly part in building console assets is that even their own Makefile downloads "common" assets from their CDN. With Nix those should probably be downloaded file by file (the gist simply includes them as tarball).

cli-ext is statically linked, because otherwise it would require special surgery similar to https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/development/web/now-cli/default.nix#L25
