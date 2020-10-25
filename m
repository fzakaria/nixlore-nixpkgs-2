From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unify nixos version suffixes across flake and non-flake builds to demonstrate flakes
Date: Sun, 25 Oct 2020 04:32:03 +0000
Message-ID: <101622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101622
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I am trying to build a small repo to demonstrate a bare minimal `flake.nix` for use with a NixOS system.

However, I get different version suffixes, and thus different systems, from flake and non-flake builds.

Is there a way to avoid this, can we fix this in nixpkgs so that this demo will work? 

https://github.com/colemickens/nixos-flake-example

The important part of the repo is that:

```
nixos-rebuild build --flake '.#mysystem'
readlink -f result
/nix/store/0imi716z1qd04pfh4zdw6mb0gnxmakjs-nixos-system-nixos-21.03.20201020.007126e
```
and 

```
export NIX_PATH=nixos-config=$(pwd)/configuration.nix:nixpkgs=https://github.com/nixos/nixpkgs/archive/nixos-unstable.tar.gz
/nix/store/zidq625i13hvbbs8alkklj8k6a191xix-nixos-system-nixos-21.03pre-git
```

produce different version suffixes, and thus build products

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101622
