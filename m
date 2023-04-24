From: "aaronpkelly" <aaronpkelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs builds different on my system, compared to inside a docker container
Date: Mon, 24 Apr 2023 23:42:52 +0000
Message-ID: <227804.c1520956100@nixpkgs.nixlore.dev>
In-Reply-To: <227804@nixpkgs.nixlore.dev>
References: <227804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227804#issuecomment-1520956100
X-GitHub-Login: aaronpkelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running the command on my system:
```
$ nix-instantiate --eval -E "(import <nixpkgs> {}).lib.version"
"23.05pre476152.2362848adf8"
```
running the command inside the `nixos/nix` docker container:
```
$ docker run --rm  nixos/nix bash -c 'nix-instantiate --eval -E "(import <nixpkgs> {}).lib.version"'
"22.11pre-git"
```
running the command inside the `nixos/nix` docker container, but updating the channels first:
```
$ docker run --rm  nixos/nix bash -c 'nix-channel --update && nix-instantiate --eval -E "(import <nixpkgs> {}).lib.version"'
unpacking channels...
"23.05pre476152.2362848adf8"
```
