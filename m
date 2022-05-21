From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gollum: 5.2.1 -> 5.2.3
Date: Sat, 21 May 2022 19:12:41 +0000
Message-ID: <171053.rc878750620@nixpkgs.nixlore.dev>
In-Reply-To: <171053.rc878594887@nixpkgs.nixlore.dev>
References: <171053@nixpkgs.nixlore.dev> <171053.rc878594887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171053#discussion_r878750620
X-GitHub-Login: bbenno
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

I was not aware of the `passthru.updateScript` mechanism. After little reading about it, I eventually found out [bundlerUpdateScript](https://github.com/NixOS/nixpkgs/blob/902fe7c1034fde45195301ad4d9358206df865f4/pkgs/development/ruby-modules/bundler-update-script/default.nix) does almost exact the same thing as the added `update.sh`. I would for this suggest removing the `update.sh` and restoring this line and using `bundlerUpdateScript` (see ad6f6d4).
The only difference will be to not explicitly setting the environment variable `BUNDLE_FORCE_RUBY_PLATFORM` telling `bundler` to not use architecture optimized gems. But I do not know whether this will cause issues.
