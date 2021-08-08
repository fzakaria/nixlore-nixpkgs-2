From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 5.1.1 -> 5.4.2
Date: Sun, 08 Aug 2021 13:32:05 +0000
Message-ID: <132325.c894798453@nixpkgs.nixlore.dev>
In-Reply-To: <132325@nixpkgs.nixlore.dev>
References: <132325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132325#issuecomment-894798453
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Outside of `nixpkgs-review`, `$CC` is not set.  `nixpkgs-review pr 132325` somehow set the variable.

```
[taku0@nuc:~/src/nixpkgs]$ echo $CC


[taku0@nuc:~/src/nixpkgs]$ nix run nixpkgs.nixpkgs-review -c nixpkgs-review pr 132325
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/132325/head:refs/nixpkgs-review/1
remote: Enumerating objects: 164, done.
remote: Counting objects: 100% (155/155), done.
remote: Compressing objects: 100% (65/65), done.
remote: Total 164 (delta 91), reused 139 (delta 87), pack-reused 9
Receiving objects: 100% (164/164), 1.52 MiB | 8.04 MiB/s, done.
Resolving deltas: 100% (91/91), completed with 46 local objects.
From https://github.com/NixOS/nixpkgs
   b5fa7e6c766..48bc8a78654  master     -> refs/nixpkgs-review/0
$ git worktree add /home/taku0/.cache/nixpkgs-review/pr-132325-2/nixpkgs 48bc8a78654d5be9a20eb64bdb54472377301f3c
Preparing worktree (detached HEAD 48bc8a78654)
Updating files: 100% (27360/27360), done.
HEAD is now at 48bc8a78654 Merge pull request #133137 from SuperSandro2000/fwts
$ git merge --no-commit --no-ff 5b8ef7ee01960266ecb04c507d0cfdbc1d2cfe30
Removing pkgs/development/compilers/swift/purity.patch
Removing pkgs/development/compilers/swift/patches/swift-package-manager-glibc-2.30.patch
Removing pkgs/development/compilers/swift/patches/swift-llvm.patch
Removing pkgs/development/compilers/swift/patches/llvm-toolchain-dir.patch
Removing pkgs/development/compilers/swift/patches/glibc-arch-headers.patch
Automatic merge went well; stopped before committing as requested
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
warning: ignoring the user-specified setting 'system', because it is a restricted setting and you are not a trusted user
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/taku0/.cache/nixpkgs-review/pr-132325-2/build.nix
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/132325

1 package built:
swift

warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
$ nix-shell /home/taku0/.cache/nixpkgs-review/pr-132325-2/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-132325-2]$ echo $CC
gcc

```
