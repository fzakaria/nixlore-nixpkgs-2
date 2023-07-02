From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl_1_1 mark as insecure/remove before 23.05 branchoff
Date: Sun, 02 Jul 2023 19:13:01 +0000
Message-ID: <210452.c1616777726@nixpkgs.nixlore.dev>
In-Reply-To: <210452@nixpkgs.nixlore.dev>
References: <210452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210452#issuecomment-1616777726
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `NIXPKGS_ALLOW_INSECURE=1 nix why-depends $(nix-instantiate --strict "<nixpkgs/nixos>" -A system) $(nix-instantiate --strict "<nixpkgs>" -A openssl_1_1)`

This does not work because the environment variable at the front is not passed to `$(...)` subshells, at least not in my shell (zsh).

Working version should be:
```sh
nix --extra-experimental-features nix-command why-depends $(NIXPKGS_ALLOW_INSECURE=1 nix-instantiate --strict "<nixpkgs/nixos>" -A system) $(NIXPKGS_ALLOW_INSECURE=1 nix-instantiate --strict "<nixpkgs>" -A openssl_1_1)
```
Separately, this still fails for me because `why-depends` outputs
```
path '/nix/store/aahb5wzwslmw898bm923nqs4yyhbxq6l-openssl-1.1.1u.drv!bin' does not contain a 'flake.nix', searching up
```
