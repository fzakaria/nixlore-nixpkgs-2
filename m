From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: init 8.0.5, 8.2.4, 8.7.0; update 8.3.2 -> 8.3.3, 8.4.0 -> 8.4.1
Date: Sat, 11 Feb 2023 16:23:57 +0000
Message-ID: <215578.c1426813836@nixpkgs.nixlore.dev>
In-Reply-To: <215578@nixpkgs.nixlore.dev>
References: <215578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215578#issuecomment-1426813836
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woah `nixpkgs-review` is neat! I'm running it to try to reproduce the failures.

First thing I've seen so far is this, but it's still going.

```bash
[connorbaker@fedora nixpkgs]$ nixpkgs-review pr 215578
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/215578/head:refs/nixpkgs-review/1
remote: Enumerating objects: 1824, done.
remote: Counting objects: 100% (1119/1119), done.
remote: Compressing objects: 100% (86/86), done.
remote: Total 1824 (delta 1060), reused 1067 (delta 1028), pack-reused 705
Receiving objects: 100% (1824/1824), 1.36 MiB | 46.56 MiB/s, done.
Resolving deltas: 100% (1285/1285), completed with 302 local objects.
From https://github.com/NixOS/nixpkgs
 * [new branch]              master                -> refs/nixpkgs-review/0
 * [new ref]                 refs/pull/215578/head -> refs/nixpkgs-review/1
$ git worktree add /home/connorbaker/.cache/nixpkgs-review/pr-215578/nixpkgs 592d3352e74deaa2a97fb31db36163d30a92eb36
Preparing worktree (detached HEAD 592d3352e74)
HEAD is now at 592d3352e74 Merge pull request #215823 from fabaff/renault-api-bump
$ git merge --no-commit --no-ff 56fd717ee3069dc07805afc78ca6af5f02e4ac9b
Automatic merge went well; stopped before committing as requested
$ nix --extra-experimental-features nix-command no-url-literals build --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/connorbaker/.cache/nixpkgs-review/pr-215578/build.nix
error: builder for '/nix/store/ixb1rldrrb92848s2sgvkd5kx3p3xgxn-TensorRT-8.4.0.6.Linux.x86_64-gnu.cuda-11.6.cudnn8.3.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       > download the 8.4.0.6 Linux x86_64 TAR package for CUDA 11.7 from
       > https://developer.nvidia.com/tensorrt.
       >
       > Once you have downloaded the file, add it to the store with the following
       > command, and try building this derivation again.
       >
       > $ nix-store --add-fixed sha256 TensorRT-8.4.0.6.Linux.x86_64-gnu.cuda-11.6.cudnn8.3.tar.gz
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/ixb1rldrrb92848s2sgvkd5kx3p3xgxn-TensorRT-8.4.0.6.Linux.x86_64-gnu.cuda-11.6.cudnn8.3.tar.gz.drv'.
[4/11/47 built (1 failed), 207 copied (3856.2/3857.0 MiB), 1394.5 MiB DL] building cuda_10.1.243_418.87.00_linux.run: 100 2453M  100 2453M    0     0  39.7M      0  0:01:01  0:01:01 --:--:-- 84.5M
```
