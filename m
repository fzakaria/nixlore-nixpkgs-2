From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gi-crystal: init at 0.17.0
Date: Mon, 17 Jul 2023 06:08:08 +0000
Message-ID: <243914.c1637433099@nixpkgs.nixlore.dev>
In-Reply-To: <243914@nixpkgs.nixlore.dev>
References: <243914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243914#issuecomment-1637433099
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make `gi-crystal` work in nix environment, several patches had to be made.

1) Added support for symbolic links for the `gi-crystal` generator;
2) Made `gi-crystal` portable to run from `nix-store`;
3) `gi-crystal` now generates the complete package including self src so you don't need to download it with `shards`.

Usage is pretty simple:
1) add `gi-crystal` to `nativeBuildInputs`
2) run `gi-crystal` in `buildPhase` to generate all required gobject bindings and copy gi-crystal package.

Example:
```
nativeBuildInputs = [ "gi-crystal" ];
  
buildPhase = ''
  runHook preBuild
    
  gi-crystal
  shards build --release -s rtfm 
```
