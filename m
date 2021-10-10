From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: unstable-2021-08-08 -> unstable-2021-10-09
Date: Sun, 10 Oct 2021 13:38:16 +0000
Message-ID: <141172.c939484098@nixpkgs.nixlore.dev>
In-Reply-To: <141172@nixpkgs.nixlore.dev>
References: <141172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141172#issuecomment-939484098
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1/ I updated only to latest, since neovide has still no release for the OpenGL version.
2/ It is a bit hacky, but you can do following:

Set LD_LIBRARY_PATH in neovide's Nix derivation:
```
LD_LIBRARY_PATH = lib.makeLibraryPath [ libglvnd libxkbcommon wayland xorg.libXcursor xorg.libXext xorg.libXrandr xorg.libXi ];
```
Clone, compile and run neovide:
```
git clone https://github.com/neovide/neovide.git
cd neovide
nix-shell -A neovide <your-patched-nixpkgs>
unset CC CXX
cargo run
```
