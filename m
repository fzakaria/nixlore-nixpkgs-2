From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix flake not working in git repository with LFS
Date: Wed, 15 Sep 2021 12:53:21 +0000
Message-ID: <137998.c919991753@nixpkgs.nixlore.dev>
In-Reply-To: <137998@nixpkgs.nixlore.dev>
References: <137998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137998#issuecomment-919991753
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that
```bash
rm flake.lock # important
nix run github:NixOS/nixpkgs/7cf9185aaeb95f79cfe9cae8689433434576aaff#nixUnstable build .#hello
```
works but
```bash
rm flake.lock # important
nix run github:NixOS/nixpkgs/release-21.05#nixUnstable build .#hello
```
doesn't. So it's https://github.com/NixOS/nixpkgs/commit/21c1c063dabc31acfff13e0e8f824288c976849b#diff-b94b72b12e07bed8c4a3b4c50242499d5efb1e32797426d319574fd613bc07ae and therefore one of https://github.com/NixOS/nix/compare/47e96bb...3c56f62093601143838af923195f630d8ffae2d4

Current bisect status:
```bash
git clone git@github.com:NixOS/nix.git
cd nix
git bisect start
git bisect good 47e96bb533f8cacc171bec9b688b134de31a48a9
git bisect bad 3c56f62093601143838af923195f630d8ffae2d4

cd ..
cat test.sh
#!/bin/sh
rm -f ../flake.lock
nix build .#nix || exit 125
nix run .#nix build ..#hello || exit 1

chmod +x test.sh
cd nix

git bisect run ../test.sh
