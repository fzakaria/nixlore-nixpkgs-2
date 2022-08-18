From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot: 3.4.4 -> 3.5
Date: Thu, 18 Aug 2022 15:19:11 +0000
Message-ID: <186692.c1219622634@nixpkgs.nixlore.dev>
In-Reply-To: <186692@nixpkgs.nixlore.dev>
References: <186692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186692#issuecomment-1219622634
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leiserfg
Following on from my previous comment, I got sound working by the following expression
```
nix-repl> y = import <nixpkgs> {}                        

nix-repl> x = import (builtins.getFlake "github:leiserfg/nixpkgs/update-godot") {}

nix-repl> y.callPackage x.godot.override {}
«derivation /nix/store/2g1c34gi8l3f273miz7g7ky5k9ar8prz-godot-3.5.drv»

nix-repl> :b y.callPackage x.godot.override {}

This derivation produced the following outputs:
  dev -> /nix/store/g3am6wcys22wkg345i0sn2ia36564gys-godot-3.5-dev
  man -> /nix/store/q19j81wpsy6hm5w1i50aaaii2ispwxvs-godot-3.5-man
  out -> /nix/store/k5fz4phfkf3ljpl7an1j7is7csnbbgbm-godot-3.5
```
This means I built a Godot based on your PR's derivation, except replacing all of its input arguments with values coming from my own system, where alsa-lib is at the correct version, etc.

This solved the problem, and the resulting Godot binary works fine and has working audio.
