From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please add jupyterlab as tool
Date: Sat, 26 Nov 2022 07:35:33 +0000
Message-ID: <170747.c1327998589@nixpkgs.nixlore.dev>
In-Reply-To: <170747@nixpkgs.nixlore.dev>
References: <170747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170747#issuecomment-1327998589
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> python3packages.jupyterlab - unfortunately fails to build on current channel 22.05

I think it is fixed now, please reopen if I'm wrong.

```shellsession
[chuang@hawthorn:~]$ nix repl
Welcome to Nix 2.11.0. Type :? for help.

nix-repl> :lf github:NixOS/nixpkgs/nixos-22.05
Added 14 variables.

nix-repl> pkgs = legacyPackages.x86_64-linux

nix-repl> :b pkgs.python3.withPackages (p: with p; [ numpy jupyterlab ]) 

This derivation produced the following outputs:
  out -> /nix/store/036ipgniv8iks6pqszzayxz2zyps38s4-python3-3.9.15-env
```
