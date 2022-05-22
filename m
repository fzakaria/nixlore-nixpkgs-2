From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gollum: 5.2.1 -> 5.2.3
Date: Sun, 22 May 2022 10:25:10 +0000
Message-ID: <171053.rc878836600@nixpkgs.nixlore.dev>
In-Reply-To: <171053.rc878594887@nixpkgs.nixlore.dev>
References: <171053@nixpkgs.nixlore.dev> <171053.rc878594887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171053#discussion_r878836600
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

Thanks, that does the job for me. I'm still unable to do `nix run .#gollum.updateScript`, but that is a problem with `bundlerUpdateScript` in general, so I'll file a separate issue for that.
