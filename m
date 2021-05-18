From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] haskell: update package set
Date: Tue, 18 May 2021 23:55:36 +0000
Message-ID: <122719.c843642430@nixpkgs.nixlore.dev>
In-Reply-To: <122719@nixpkgs.nixlore.dev>
References: <122719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122719#issuecomment-843642430
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto Feel free to open an issue about this in ~~[NixOS/cabal2nix](https://github.com/nixos/cabal2nix)~~ (or here in nixpkgs). The failure is very interesting and I can't reproduce it (perhaps you are on non `x86_64-linux`?).

Does `nix-env -qaP --json -f /path/to/nixpkgs --arg config "{ allowAliases = false; }"` trigger the failure as well? My best guess is that this check is triggered somehow: <https://github.com/NixOS/nixpkgs/blob/a8f71f069fe0e9d496b60b0a445f93ca2f607269/pkgs/stdenv/generic/default.nix#L167>
