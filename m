From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.keras: 2.4.3 -> 2.7.0
Date: Thu, 25 Nov 2021 22:15:56 +0000
Message-ID: <147418.c979492287@nixpkgs.nixlore.dev>
In-Reply-To: <147418@nixpkgs.nixlore.dev>
References: <147418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147418#issuecomment-979492287
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears pypi no longer has the source for Keras versions > 2.4.3, so this build doesn't actually work?

It works but only via tarballs.nixos.org
```
# cat test.nix                                                               
with import <nixpkgs> {};

let
  pname = "Keras";
  version = "2.4.3";
in
  python3.pkgs.fetchPypi {
    inherit pname version;
    sha256 = "fedd729b52572fb108a98e3d97e1bac10a81d3917d2103cc20ab2a5f03beb973";
  }
# nix-build test.nix --substituters ""                                             
this derivation will be built:
  /nix/store/k3lvzbprfd3arxy0vl8rljnzw7hb6w1z-Keras-2.4.3.tar.gz.drv
Resolved derivation: '/nix/store/k3lvzbprfd3arxy0vl8rljnzw7hb6w1z-Keras-2.4.3.tar.gz.drv' -> '/nix/store/0b6b3dswcg4zphw7x85apqbk1yrz16a1-Keras-2.4.3.tar.gz.drv'...
building '/nix/store/0b6b3dswcg4zphw7x85apqbk1yrz16a1-Keras-2.4.3.tar.gz.drv'...

trying http://tarballs.nixos.org/sha256/fedd729b52572fb108a98e3d97e1bac10a81d3917d2103cc20ab2a5f03beb973
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  284k  100  284k    0     0  2732k      0 --:--:-- --:--:-- --:--:-- 2732k
/nix/store/6kb2ifkq9fczkscmwfk6d0526rafdpam-Keras-2.4.3.tar.gz
```
