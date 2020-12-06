From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zettlr: 1.7.5 -> 1.8.7
Date: Sun, 06 Dec 2020 18:51:23 +0000
Message-ID: <106074.c739545979@nixpkgs.nixlore.dev>
In-Reply-To: <106074@nixpkgs.nixlore.dev>
References: <106074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106074#issuecomment-739545979
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @sternenseemann, I tested here and it's working correctly. 

```
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 106074"                  
these 11 paths will be fetched (3.20 MiB download, 15.78 MiB unpacked):
  /nix/store/2j41iacjcpdy47wyynpbiwkl8xprry9d-nix-2.3.8-man
  /nix/store/4fqaq99gnqmc4vr9rjbyslq4gn9ckl3k-nixpkgs-review-2.4.2
  /nix/store/8bgqvkqs7jm1k1z12sa0ndrbdh859x2f-nix-2.3.8
  /nix/store/fwr8jsgnrpvplvd1nb4bfwnyslvg9pkn-aws-checksums-0.1.7
  /nix/store/i8q3x671kxp40wy3dgvl3li0j13sw00y-aws-c-event-stream-0.1.1
  /nix/store/phjj29ppcccwxlr1fv8pwfkxyn0hah4x-busybox-1.31.1-x86_64-unknown-linux-musl
  /nix/store/q0wr6hrhf09bdb09jll95mzzd64awv0l-aws-sdk-cpp-1.7.90
  /nix/store/vqykf0xcrdpsbmm8f49kkpbbqfn6j2k1-editline-1.17.0
  /nix/store/wzd4hqwb653673acavgrvpzqigl7cjzi-boehm-gc-8.0.4
  /nix/store/xwwgs95misy6q6xbfjzjrvpzml5ik9xd-libsodium-1.0.18
  /nix/store/yi6wrn7j7m60q21hrgf5ac2wlm5nx6l1-aws-c-common-0.3.11
copying path '/nix/store/phjj29ppcccwxlr1fv8pwfkxyn0hah4x-busybox-1.31.1-x86_64-unknown-linux-musl' from 'https://cache.nixos.org'...
copying path '/nix/store/2j41iacjcpdy47wyynpbiwkl8xprry9d-nix-2.3.8-man' from 'https://cache.nixos.org'...
copying path '/nix/store/wzd4hqwb653673acavgrvpzqigl7cjzi-boehm-gc-8.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/vqykf0xcrdpsbmm8f49kkpbbqfn6j2k1-editline-1.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yi6wrn7j7m60q21hrgf5ac2wlm5nx6l1-aws-c-common-0.3.11' from 'https://cache.nixos.org'...
copying path '/nix/store/fwr8jsgnrpvplvd1nb4bfwnyslvg9pkn-aws-checksums-0.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/xwwgs95misy6q6xbfjzjrvpzml5ik9xd-libsodium-1.0.18' from 'https://cache.nixos.org'...
copying path '/nix/store/i8q3x671kxp40wy3dgvl3li0j13sw00y-aws-c-event-stream-0.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/q0wr6hrhf09bdb09jll95mzzd64awv0l-aws-sdk-cpp-1.7.90' from 'https://cache.nixos.org'...
copying path '/nix/store/8bgqvkqs7jm1k1z12sa0ndrbdh859x2f-nix-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/4fqaq99gnqmc4vr9rjbyslq4gn9ckl3k-nixpkgs-review-2.4.2' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/106074/head:refs/nixpkgs-review/1
remote: Enumerating objects: 4527, done.
remote: Counting objects: 100% (4527/4527), done.
remote: Compressing objects: 100% (21/21), done.
remote: Total 8977 (delta 4511), reused 4512 (delta 4504), pack-reused 4450
Receiving objects: 100% (8977/8977), 4.65 MiB | 8.36 MiB/s, done.
Resolving deltas: 100% (6785/6785), completed with 1148 local objects.
From https://github.com/NixOS/nixpkgs
   b863ef1e5f3..82294a1f2b1  master                -> refs/nixpkgs-review/0
 + d97be39275c...94faa9875fa refs/pull/106074/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/thiago/.cache/nixpkgs-review/pr-106074/nixpkgs 82294a1f2b1bd817163510f0353498499d5026b1
Preparing worktree (detached HEAD 82294a1f2b1)
HEAD is now at 82294a1f2b1 neatvnc: 0.3.2 -> 0.4.0
$ git merge --no-commit 94faa9875fad147f3226c7881b271bde42154f38
Automatic merge went well; stopped before committing as requested
warning: unknown setting 'experimental-features'
warning: unknown setting 'preallocate-contents'
warning: unknown setting 'experimental-features'
warning: unknown setting 'preallocate-contents'
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/pr-106074/build.nix
warning: unknown setting 'experimental-features'
warning: unknown setting 'preallocate-contents'
[12 built, 417 copied (1663.9 MiB), 350.3 MiB DL]
https://github.com/NixOS/nixpkgs/pull/106074
1 package built:
zettlr

warning: unknown setting 'experimental-features'
warning: unknown setting 'preallocate-contents'
$ nix-shell /home/thiago/.cache/nixpkgs-review/pr-106074/shell.nix
warning: unknown setting 'experimental-features'
warning: unknown setting 'preallocate-contents'
these paths will be fetched (0.42 MiB download, 2.39 MiB unpacked):
  /nix/store/63fv8bz35y6nkyif07mym7646n6qk4ns-bash-interactive-4.4-p23-dev
  /nix/store/82lxhlys1kvkvk9xlf8qd3ri6lwa43d3-bash-interactive-4.4-p23-info
  /nix/store/ab516d4hzp1z7nq8wqq3igzgagmnrc8j-bash-interactive-4.4-p23-doc
copying path '/nix/store/82lxhlys1kvkvk9xlf8qd3ri6lwa43d3-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/ab516d4hzp1z7nq8wqq3igzgagmnrc8j-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/63fv8bz35y6nkyif07mym7646n6qk4ns-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
```
