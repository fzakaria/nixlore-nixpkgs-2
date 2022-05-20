From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gollum: 5.2.1 -> 5.2.3
Date: Fri, 20 May 2022 23:29:27 +0000
Message-ID: <171053.rc878594887@nixpkgs.nixlore.dev>
In-Reply-To: <171053.patch.04c1aad73555@nixpkgs.nixlore.dev>
References: <171053@nixpkgs.nixlore.dev> <171053.patch.04c1aad73555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171053#discussion_r878594887
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gollum/default.nix b/pkgs/applications/misc/gollum/default.nix
> @@ -1,37 +1,21 @@
> [...]
> -    mkdir -p $out/bin
> -    makeWrapper ${env}/bin/gollum $out/bin/gollum \
> -      --prefix PATH ":" ${lib.makeBinPath [ git docutils perl]}
> -    makeWrapper ${env}/bin/gollum-migrate-tags $out/bin/gollum-migrate-tags \
> -      --prefix PATH ":" ${lib.makeBinPath [ git ]}
> -  '';
> -
> -  passthru.updateScript = bundlerUpdateScript "gollum";

Could you reintroduce `update.sh` as `passthru.updateScript`? That makes it easier to find it, so I can just type `nix shell .#gollum.updateScript`. To me another bonus would be if the script would expect to be run at Nixpkgs root, so one could update the package in one line, by running `nix run .#gollum.updateScript` and one wouldn't need to navigate to the directory.
