From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.19.3 -> 0.19.5
Date: Fri, 21 May 2021 08:03:02 +0000
Message-ID: <123874.c845746175@nixpkgs.nixlore.dev>
In-Reply-To: <123874@nixpkgs.nixlore.dev>
References: <123874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123874#issuecomment-845746175
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the `cargoSha256` is not deterministic. On my machine, I get `/nix/store/z3qyhf3phdgwj96rm824xqdxkw3zshj9-tree-sitter-0.19.5-vendor.tar.gz.drv` but on CI we have `/nix/store/h68df2804rgfcdkcf4f8mp1kxqq4qb3r-tree-sitter-0.19.5-vendor.tar.gz` and thus the build fails, correctly complaining about a sha256 mismatch.

@Profpatsch carnix / cargo2nix to the rescue? Any preferences or do you have something prepared already? EDIT: carnix does not work with tree-sitter's Cargo.lock and seems abandoned (404). I have updated the cargo hash for now. Not sure why I have a different one locally. There's definitely something funny going on.

Further, tree-sitter-yaml does not seem to build on MacOS. `<vector>` cannot be found which seems very odd. Since I don't have Mac, I'm unable to investigate this. How shall we proceed with this?
