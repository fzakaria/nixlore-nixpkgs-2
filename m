From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unifi does not start in NixOS 23.05
Date: Fri, 30 Aug 2024 22:54:46 +0000
Message-ID: <236293.c2322526125@nixpkgs.nixlore.dev>
In-Reply-To: <236293@nixpkgs.nixlore.dev>
References: <236293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236293#issuecomment-2322526125
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh god what pain. I had a unifi setup that apparently had been running mongodb 4.2, you can only migrate that to 4.4, I didn't notice that in time, and mongodb-4_4 has been removed from NixOS 24.05.. Currently waiting for this monster to build to try the upgrade:

```shell
NIXPKGS_ALLOW_UNFREE=1 nix \
  --extra-experimental-features nix-command \
  --extra-experimental-features flakes \
  shell  --impure \
  github:nixos/nixpkgs/nixos-23.11#mongodb-4_4
```
