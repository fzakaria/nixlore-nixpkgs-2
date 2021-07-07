From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Buttercup Password Manager
Date: Wed, 07 Jul 2021 18:13:46 +0000
Message-ID: <129523.c875822383@nixpkgs.nixlore.dev>
In-Reply-To: <129523@nixpkgs.nixlore.dev>
References: <129523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129523#issuecomment-875822383
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try packaging it yourself
use ripgrep to search nixpkgs for npm commands that are run in the aur pkgbuild
https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=buttercup-desktop
read the comments too

for example
`rg -Sp -C 10 'npm run build' | less -RF`

to build the default.nix use `nix-build -E "with import <nixpkgs> {}; callPackage ./default.nix {}"`
