From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustup with NixOS causes an cc linker error
Date: Sat, 27 Mar 2021 16:47:17 +0000
Message-ID: <103642.c808760545@nixpkgs.nixlore.dev>
In-Reply-To: <103642@nixpkgs.nixlore.dev>
References: <103642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103642#issuecomment-808760545
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those using the experimental nix flakes system and stumbling on this issue, you can get around with:
```
nix shell nixpkgs#cargo nixpkgs#gcc --command cargo build
```
(note that here the default/global `nixpkgs` always points to the master branch, I'd recommend using another one with `nix registry add nixpkgs github:nixos/nixpkgs/nixpkgs-unstable` to follow the branch `nixpkgs-unstable` for which most packages are cached by hydra)
