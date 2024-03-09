From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request: `pkgs.formats.kdl` to support applications adopting KDL config language
Date: Sat, 09 Mar 2024 21:04:58 +0000
Message-ID: <198655.c1986980023@nixpkgs.nixlore.dev>
In-Reply-To: <198655@nixpkgs.nixlore.dev>
References: <198655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198655#issuecomment-1986980023
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, there is now a working(?) implementation of this at https://github.com/feathecutie/nixpkgs/tree/formats-kdl.

The only remaining issue is that I can't get the NixOS manual to build on this branch when I define any NixOS option with type `(pkgs.formats.kdl {}).type`. Instead, I keep encountering `error: stack overflow (possible infinite recursion)` when trying to build the manual using something like `nix-build nixos/release.nix -A manual.x86_64-linux`, probably because it is trying to recursively generate the type documentation even though the type documentation should be overridden.

Feel free to use this code (and feel free to open a nixpkgs PR with it if you manage to fix this, otherwise I'll probably keep trying stuff out and open a PR myself).
