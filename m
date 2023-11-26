From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python fails to build with enableOptimizations = true on aarch64-darwin
Date: Sun, 26 Nov 2023 19:46:29 +0000
Message-ID: <214040.c1826879418@nixpkgs.nixlore.dev>
In-Reply-To: <214040@nixpkgs.nixlore.dev>
References: <214040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214040#issuecomment-1826879418
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pelme I think this can be closed.
```console
$ nix-build -I nixpkgs=flake:github:nixos/nixpkgs/master -E 'with import <nixpkgs> { }; python311.override { enableOptimizations = true; }'
/nix/store/gz619rpl5pi4y9316fr58fn8bwwrg26k-python3-3.11.6
$ echo $?
0
$ nix-info
system: "aarch64-darwin", multi-user?: yes, version: nix-env (Nix) 2.13.6, channels(n8henrie): "", channels(root): "", nixpkgs: /nix/store/wzr2makc1ww4h82qj9rgpg8ij5am0w40-source
```
