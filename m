From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman throws OpenSSL error
Date: Fri, 29 Sep 2023 17:06:34 +0000
Message-ID: <258007.c1741230711@nixpkgs.nixlore.dev>
In-Reply-To: <258007@nixpkgs.nixlore.dev>
References: <258007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258007#issuecomment-1741230711
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I can't seem to reproduce.

```bash
$ git remote get-url origin       
git@github.com:/nixos/nixpkgs
$ git rev-parse HEAD
ff75cea66debc664ef1b4791e2eaa046068323c3
$ NIXPKGS_ALLOW_UNFREE=1 nix shell --impure .\#postman
```
and then an `https` request to `google.com` yields
![PostmanSSLOnMaster](https://github.com/NixOS/nixpkgs/assets/6321578/a04d6b00-7b6d-46cf-87d0-4814ae8d6103).

But, I'll leave this open since I believe people could be having problems. I checked my `PATH` and `LD_LIBRARY_PATH` and don't see `openssl` except for
```bash
$ strings ./result/bin/postman                                                    
#! /nix/store/vqvj60h076bhqj6977caz0pfxs6543nb-bash-5.2-p15/bin/bash -e
export PATH='/nix/store/j6qz0m5v7isggghdwr5ysf5mwxcq014l-openssl-3.0.10-bin/bin'
exec -a "$0" "/nix/store/xs7p2w8l16mr5xji1m3y2lfschrpap2c-postman-10.18.6/bin/.postman-wrapped__"  "$@" 
```
so `postman` _should_ be using `openssl 3.0.10`.
