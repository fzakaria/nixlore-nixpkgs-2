From: "putchar" <putchar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Wed, 18 Aug 2021 22:06:46 +0000
Message-ID: <134657.c901460918@nixpkgs.nixlore.dev>
In-Reply-To: <134657@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#issuecomment-901460918
X-GitHub-Login: putchar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 134657` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 2 packages failed to build:
> * ocamlPackages.callipyge
> * ocamlPackages.noise
> 
> 3 packages built:
> * ocamlPackages.chacha
> * ocamlPackages.rfc7748
> * ocamlPackages.tweetnacl

i think my issue isnt related with your pr:

```
00:02 $ nixpkgs-review pr 134657 --post-result
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/134657/head:refs/nixpkgs-review/1
remote: Enumerating objects: 46, done.
remote: Counting objects: 100% (30/30), done.
remote: Total 46 (delta 30), reused 30 (delta 30), pack-reused 16
Unpacking objects: 100% (46/46), 9.31 KiB | 561.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   925953db858..c570c4885c2  master                -> refs/nixpkgs-review/0
   f6802481698..0321ef00bb3  refs/pull/134657/head -> refs/nixpkgs-review/1
$ git worktree add /home/putchar/.cache/nixpkgs-review/pr-134657/nixpkgs c570c4885c2facbece14f3e2cc51b8456d4fae01
Preparing worktree (detached HEAD c570c4885c2)
Updating files: 100% (27440/27440), done.
HEAD is now at c570c4885c2 Merge pull request #134660 from dbirks/cypress-8.3.0
$ nix-env --option system x86_64-linux -f /home/putchar/.cache/nixpkgs-review/pr-134657/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 0321ef00bb31a20bd7c338137edab0200405dfe9
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/putchar/.cache/nixpkgs-review/pr-134657/nixpkgs -qaP --xml --out-path --show-trace --meta
5 packages added:
ocamlPackages.callipyge (init at 0.2) ocamlPackages.chacha (init at 1.0.0) ocamlPackages.noise (init at 0.2.0) ocamlPackages.rfc7748 (init at 1.0) ocamlPackages.tweetnacl (init at 2018-04-24)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/putchar/.cache/nixpkgs-review/pr-134657/build.nix
error: builder for '/nix/store/0g2a5mqv8xgimqh8v4bdad9ji4jk9npj-source.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://github.com/oklm-wth/Callipyge/archive/v0.2.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     9    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/0g2a5mqv8xgimqh8v4bdad9ji4jk9npj-source.drv'.
error: 1 dependencies of derivation '/nix/store/i1pyxkxxhkrxhsrw0qjibcka126wa0ch-ocaml4.12.0-callipyge-0.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/brfac66ml52rgy8hx8kyyk2z35p6fnq6-ocaml4.12.0-noise-0.2.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/mh51nvnkr1ks76l062wbv005mwhw33px-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/134657

2 packages failed to build:
ocamlPackages.callipyge ocamlPackages.noise

3 packages built:
ocamlPackages.chacha ocamlPackages.rfc7748 ocamlPackages.tweetnacl

error: build log of '/nix/store/i1pyxkxxhkrxhsrw0qjibcka126wa0ch-ocaml4.12.0-callipyge-0.2.drv' is not available
error: build log of '/nix/store/qbhha6f4hw880bx4a810aybjr68dy9lj-ocaml4.12.0-callipyge-0.2' is not available
Posting result comment on https://github.com/NixOS/nixpkgs/pull/134657
$ nix-shell /home/putchar/.cache/nixpkgs-review/pr-134657/shell.nix
these 7 paths will be fetched (1.96 MiB download, 11.66 MiB unpacked):
  /nix/store/4k0zv5nyq53yhmp9sk6iafxlbrzs5xsn-bash-interactive-4.4-p23-man
  /nix/store/iz7bgfvjmwdz3vgmzryhfkqwbn8zr2jn-ncurses-6.2
  /nix/store/l8vm3mc9jjyyafnbfk2clrw9q2jmap9b-bash-interactive-4.4-p23-doc
  /nix/store/nvrscqqbv2ybx0ys6nid30nxajh9qb3m-bash-interactive-4.4-p23-info
  /nix/store/r759ls1ah0cmqc8009q7b1xn91sg57q0-readline-7.0p5
  /nix/store/w07a7k61dw5gnsyxj3kgcq3shr76jax8-bash-interactive-4.4-p23
  /nix/store/xq77wmzk8d306anyk9rsvl4i4h7ihchw-bash-interactive-4.4-p23-dev
copying path '/nix/store/l8vm3mc9jjyyafnbfk2clrw9q2jmap9b-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/nvrscqqbv2ybx0ys6nid30nxajh9qb3m-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/4k0zv5nyq53yhmp9sk6iafxlbrzs5xsn-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/iz7bgfvjmwdz3vgmzryhfkqwbn8zr2jn-ncurses-6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/r759ls1ah0cmqc8009q7b1xn91sg57q0-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/w07a7k61dw5gnsyxj3kgcq3shr76jax8-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/xq77wmzk8d306anyk9rsvl4i4h7ihchw-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...

[ nix-shell: review-shell ]

[ λ .cache/nixpkgs-review/pr-134657 ]

```
i will try again 

edit: this link is empty to me (http 404)
https://github.com/oklm-wth/Callipyge/archive/v0.2.tar.gz

i think it should be:
https://github.com/oklm-wsh/callipyge/archive/v0.2.tar.gz

i do not understand why ofborg did not have the same issue as me
