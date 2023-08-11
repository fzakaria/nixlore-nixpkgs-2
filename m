From: "iofq" <iofq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framesh: 0.6.6 -> 0.6.7
Date: Fri, 11 Aug 2023 04:03:51 +0000
Message-ID: <248460.c1674185584@nixpkgs.nixlore.dev>
In-Reply-To: <248460@nixpkgs.nixlore.dev>
References: <248460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248460#issuecomment-1674185584
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nothing dependent on this pkg:
```
[e@<redacted> nixpkgs](master)$ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
these 5 paths will be fetched (0.78 MiB download, 10.02 MiB unpacked):
  /nix/store/0xpv4lac3ybc6hm9gg7ywkdazs4vsj8l-file-5.44
  /nix/store/2y0q33dmn7846bpqcnfch4a0q2q6dmya-patchelf-0.15.0
  /nix/store/5s1yg5l36wzgy1dj0vv1ibarc4g7vrdr-stdenv-linux
  /nix/store/bjmih4hvg44ac1v6q876y593qqj3dmzm-nixpkgs-review-2.9.1
  /nix/store/vg9f8pmd2g0x3gb53nxwkw3yxizl3jpk-gnumake-4.4.1
copying path '/nix/store/bjmih4hvg44ac1v6q876y593qqj3dmzm-nixpkgs-review-2.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/vg9f8pmd2g0x3gb53nxwkw3yxizl3jpk-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2y0q33dmn7846bpqcnfch4a0q2q6dmya-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0xpv4lac3ybc6hm9gg7ywkdazs4vsj8l-file-5.44' from 'https://cache.nixos.org'...
copying path '/nix/store/5s1yg5l36wzgy1dj0vv1ibarc4g7vrdr-stdenv-linux' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
From https://github.com/NixOS/nixpkgs
 * [new branch]        master     -> refs/nixpkgs-review/0
$ git worktree add /home/e/.cache/nixpkgs-review/rev-8b07a0f0a9ef40471a91a6a588d0fb07b00df680/nixpkgs 64e38c5f1f97a9fd2256dee7a57d77f16531e3dc
Preparing worktree (detached HEAD 64e38c5f)
Updating files: 100% (36600/36600), done.
HEAD is now at 64e38c5f Merge pull request #248452 from aaronjheng/csvdiff
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/e/.cache/nixpkgs-review/rev-8b07a0f0a9ef40471a91a6a588d0fb07b00df680/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation

$ git merge --no-commit --no-ff 8b07a0f0a9ef40471a91a6a588d0fb07b00df680
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/e/.cache/nixpkgs-review/rev-8b07a0f0a9ef40471a91a6a588d0fb07b00df680/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package updated:
framesh (0.6.6 → 0.6.7)

$ nix build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/e/.cache/nixpkgs-review/rev-8b07a0f0a9ef40471a91a6a588d0fb07b00df680/build.nix
1 package built:
framesh

$ /nix/store/rn5l7fpw7gb0qrn6kgbcypikimaqqf9g-nix-2.13.3/bin/nix-shell /home/e/.cache/nixpkgs-review/rev-8b07a0f0a9ef40471a91a6a588d0fb07b00df680/shell.nix
```
