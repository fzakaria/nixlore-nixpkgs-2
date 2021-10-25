From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 25 Oct 2021 19:01:10 +0000
Message-ID: <119110.c951217360@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-951217360
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for the lulz I will try to bisect (will update this - tell me if I could improve something):

On top of https://github.com/mohe2015/nixpkgs/tree/staging-coreutils-regression:
```
nix build -L --out-link ../persistent-peertube .#peertube
sudo nix-store --gc --print-roots | grep persistent-peertube
sudo nix-collect-garbage -d # probably breaks everything (seems like it doesn't keep build dependencies?)
git clone git://git.sv.gnu.org/coreutils
cd coreutils
git bisect start
git bisect good v8.32
git bisect bad v9.0
# edit that rev in pkgs/tools/misc/coreutils/default.nix and also remove sha256
nix build --impure -L .#testPeertube
```
Edit: I'm stupid I need to wrap dependencies not peertube itself.
