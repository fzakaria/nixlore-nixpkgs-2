From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: add pcre2 to fix cross
Date: Tue, 22 Aug 2023 02:39:41 +0000
Message-ID: <250610.c1687329005@nixpkgs.nixlore.dev>
In-Reply-To: <250610@nixpkgs.nixlore.dev>
References: <250610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250610#issuecomment-1687329005
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That error occurs in the native build as well, and appears to be caused by harmless missing `Requires.private` dependencies. The real error is later:
```
Builder called die: Cannot wrap '/nix/store/vnrgzs1llc6a9a7md9pnmgkzbcgqhy7z-gdk-pixbuf-armv6l-unknown-linux-gnueabihf-2.42.10/bin/gdk-pixbuf-thumbnailer' because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/l27vvihygpnqcbjz34imfjj6dj2jx3bn-make-shell-wrapper-hook/nix-support/setup-hook
43 makeShellWrapper /nix/store/l27vvihygpnqcbjz34imfjj6dj2jx3bn-make-shell-wrapper-hook/nix-support/setup-hook
36 makeWrapper /nix/store/l27vvihygpnqcbjz34imfjj6dj2jx3bn-make-shell-wrapper-hook/nix-support/setup-hook
132 _callImplicitHook /nix/store/ypp192asf7wwb2da0df4v7c9jgd8mf7r-stdenv-linux/setup
144 _eval /nix/store/ypp192asf7wwb2da0df4v7c9jgd8mf7r-stdenv-linux/setup
87 runHook /nix/store/ypp192asf7wwb2da0df4v7c9jgd8mf7r-stdenv-linux/setup
1404 installPhase /nix/store/ypp192asf7wwb2da0df4v7c9jgd8mf7r-stdenv-linux/setup
1596 genericBuild /nix/store/ypp192asf7wwb2da0df4v7c9jgd8mf7r-stdenv-linux/setup
6 main /nix/store/6xg259477c90a229xwmb53pdfkn6ig3g-default-builder.sh
```
