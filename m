From: "herrmoltke" <herrmoltke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scudo memory allocator segfaults when upgrading from 20.09 to 21.05
Date: Thu, 17 Jun 2021 13:19:20 +0000
Message-ID: <127070.c863232879@nixpkgs.nixlore.dev>
In-Reply-To: <127070@nixpkgs.nixlore.dev>
References: <127070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127070#issuecomment-863232879
X-GitHub-Login: herrmoltke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here; also running hardened Linux kernel.

Maybe useful additional context: when I run `nix-collect-garbage -d` first, the following immediately precedes the segfault:
```
copying path '/nix/store/f475vzr63m77nfww608dni9385ahpvl1-nix-2.3.12' from 'https://cache.nixos.org'...
downloading 'https://cache.nixos.org/nar/1zg4wj9llxhp3yzjmbcwg0f4x79z6aa4ik0mxg5np4llxi8svvvz.nar.xz'...
building '/nix/store/cyabp6896yjakhr3nqd4hw0h2zwnzqnc-nixos-rebuild.drv'...
fish: “sudo nixos-rebuild switch --sho…” terminated by signal SIGSEGV (Address boundary error)
```
without running that command first, this does:
```
evaluating file '/nix/store/7fzian8afq2d8cm1h0igl4ghcaxvlj8m-nixos-21.05.993.93963c27b93/nixos/pkgs/development/tools/jq/default.nix'
evaluating file '/nix/store/7fzian8afq2d8cm1h0igl4ghcaxvlj8m-nixos-21.05.993.93963c27b93/nixos/pkgs/development/libraries/oniguruma/default.nix'
fish: “sudo nixos-rebuild switch --sho…” terminated by signal SIGSEGV (Address boundary error)
```
