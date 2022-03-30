From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: sanitize name
Date: Wed, 30 Mar 2022 02:38:45 +0000
Message-ID: <166265.c1082559498@nixpkgs.nixlore.dev>
In-Reply-To: <166265@nixpkgs.nixlore.dev>
References: <166265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166265#issuecomment-1082559498
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: nevermind `url = file:///home/artturin/gitsig@ns.nvim;` doesn't work for repos with no @ either

there's still a issue
```nix
nix-repl> :b pkgs.fetchgit { url = file:///home/artturin/gitsig@ns.nvim; }
gitsig-ns.nvim> exporting file:///home/artturin/gitsig@ns.nvim (rev HEAD) into /nix/store/260qbb4242xmf46a2s6naqa64s8a8k15-gitsig-ns.nvim
gitsig-ns.nvim> + url=
gitsig-ns.nvim> + rev=
gitsig-ns.nvim> + expHash=
gitsig-ns.nvim> + hashType=
gitsig-ns.nvim> + deepClone=
gitsig-ns.nvim> + leaveDotGit=
gitsig-ns.nvim> + fetchSubmodules=
gitsig-ns.nvim> + fetchLFS=
gitsig-ns.nvim> + builder=
gitsig-ns.nvim> + branchName=
gitsig-ns.nvim> + out=/nix/store/260qbb4242xmf46a2s6naqa64s8a8k15-gitsig-ns.nvim
gitsig-ns.nvim> + http_proxy=
gitsig-ns.nvim> + GIT_SSL_CAINFO=/nix/store/v9z7wbnbrl7ksn6zwrqbw8hbbfildisq-nss-cacert-3.74/etc/ssl/certs/ca-bundle.crt
gitsig-ns.nvim> + fullRev=
gitsig-ns.nvim> + humanReadableRev=
gitsig-ns.nvim> + commitDate=
gitsig-ns.nvim> + commitDateStrict8601=
gitsig-ns.nvim> + test -n ''
gitsig-ns.nvim> + deepClone=
gitsig-ns.nvim> + test '' '!=' 1
gitsig-ns.nvim> + leaveDotGit=
gitsig-ns.nvim> + argi=0
gitsig-ns.nvim> + argfun=
gitsig-ns.nvim> + for arg in "$@"
gitsig-ns.nvim> + test -z ''
gitsig-ns.nvim> + case $arg in
gitsig-ns.nvim> + builder=true
gitsig-ns.nvim> + for arg in "$@"
gitsig-ns.nvim> + test -z ''
gitsig-ns.nvim> + case $arg in
gitsig-ns.nvim> + argfun=set_url
gitsig-ns.nvim> + for arg in "$@"
gitsig-ns.nvim> + test -z set_url
gitsig-ns.nvim> + case $argfun in
gitsig-ns.nvim> + var=url
gitsig-ns.nvim> ++ printf %q file:///home/artturin/gitsig@ns.nvim
gitsig-ns.nvim> + eval url=file:///home/artturin/gitsig@ns.nvim
gitsig-ns.nvim> ++ url=file:///home/artturin/gitsig@ns.nvim
gitsig-ns.nvim> + argfun=
gitsig-ns.nvim> + for arg in "$@"
gitsig-ns.nvim> + test -z ''
gitsig-ns.nvim> + case $arg in
gitsig-ns.nvim> + argfun=set_out
gitsig-ns.nvim> + for arg in "$@"
gitsig-ns.nvim> + test -z set_out
gitsig-ns.nvim> + case $argfun in
gitsig-ns.nvim> + var=out
gitsig-ns.nvim> ++ printf %q /nix/store/260qbb4242xmf46a2s6naqa64s8a8k15-gitsig-ns.nvim
gitsig-ns.nvim> + eval out=/nix/store/260qbb4242xmf46a2s6naqa64s8a8k15-gitsig-ns.nvim
gitsig-ns.nvim> ++ out=/nix/store/260qbb4242xmf46a2s6naqa64s8a8k15-gitsig-ns.nvim
gitsig-ns.nvim> + argfun=
gitsig-ns.nvim> + for arg in "$@"
gitsig-ns.nvim> + test -z ''
gitsig-ns.nvim> + case $arg in
gitsig-ns.nvim> + argfun=set_rev
gitsig-ns.nvim> + for arg in "$@"
gitsig-ns.nvim> + test -z set_rev
gitsig-ns.nvim> + case $argfun in
gitsig-ns.nvim> + var=rev
gitsig-ns.nvim> ++ printf %q HEAD
gitsig-ns.nvim> + eval rev=HEAD
gitsig-ns.nvim> ++ rev=HEAD
gitsig-ns.nvim> + argfun=
gitsig-ns.nvim> + for arg in "$@"
gitsig-ns.nvim> + test -z ''
gitsig-ns.nvim> + case $arg in
gitsig-ns.nvim> + fetchSubmodules=true
gitsig-ns.nvim> + test -z file:///home/artturin/gitsig@ns.nvim
gitsig-ns.nvim> + exit_handlers=()
gitsig-ns.nvim> + trap run_exit_handlers EXIT
gitsig-ns.nvim> + test -n ''
gitsig-ns.nvim> + test -z ''
gitsig-ns.nvim> + branchName=fetchgit
gitsig-ns.nvim> + test -n true
gitsig-ns.nvim> + test -n /nix/store/260qbb4242xmf46a2s6naqa64s8a8k15-gitsig-ns.nvim -a -n file:///home/artturin/gitsig@ns.nvim -a -n HEAD
gitsig-ns.nvim> + mkdir -p /nix/store/260qbb4242xmf46a2s6naqa64s8a8k15-gitsig-ns.nvim
gitsig-ns.nvim> + clone_user_rev /nix/store/260qbb4242xmf46a2s6naqa64s8a8k15-gitsig-ns.nvim file:///home/artturin/gitsig@ns.nvim HEAD
gitsig-ns.nvim> + local dir=/nix/store/260qbb4242xmf46a2s6naqa64s8a8k15-gitsig-ns.nvim
gitsig-ns.nvim> + local url=file:///home/artturin/gitsig@ns.nvim
gitsig-ns.nvim> + local rev=HEAD
gitsig-ns.nvim> + '[' -n '' ']'
gitsig-ns.nvim> + case "$rev" in
gitsig-ns.nvim> + clone /nix/store/260qbb4242xmf46a2s6naqa64s8a8k15-gitsig-ns.nvim file:///home/artturin/gitsig@ns.nvim '' HEAD
gitsig-ns.nvim> + local top=/build
gitsig-ns.nvim> + local dir=/nix/store/260qbb4242xmf46a2s6naqa64s8a8k15-gitsig-ns.nvim
gitsig-ns.nvim> + local url=file:///home/artturin/gitsig@ns.nvim
gitsig-ns.nvim> + local hash=
gitsig-ns.nvim> + local ref=HEAD
gitsig-ns.nvim> + cd /nix/store/260qbb4242xmf46a2s6naqa64s8a8k15-gitsig-ns.nvim
gitsig-ns.nvim> + init_remote file:///home/artturin/gitsig@ns.nvim
gitsig-ns.nvim> + local url=file:///home/artturin/gitsig@ns.nvim
gitsig-ns.nvim> + clean_git init --initial-branch=master
gitsig-ns.nvim> + git init --initial-branch=master
gitsig-ns.nvim> Initialized empty Git repository in /nix/store/260qbb4242xmf46a2s6naqa64s8a8k15-gitsig-ns.nvim/.git/
gitsig-ns.nvim> + clean_git remote add origin file:///home/artturin/gitsig@ns.nvim
gitsig-ns.nvim> + git remote add origin file:///home/artturin/gitsig@ns.nvim
gitsig-ns.nvim> + '[' -n '' ']'
gitsig-ns.nvim> + '[' -n '' ']'
gitsig-ns.nvim> + true
gitsig-ns.nvim> + checkout_ref '' HEAD
gitsig-ns.nvim> + local hash=
gitsig-ns.nvim> + local ref=HEAD
gitsig-ns.nvim> + [[ -n '' ]]
gitsig-ns.nvim> + test -z HEAD
gitsig-ns.nvim> + test -n HEAD
gitsig-ns.nvim> + clean_git fetch --progress --depth 1 origin +HEAD
gitsig-ns.nvim> + git fetch --progress --depth 1 origin +HEAD
gitsig-ns.nvim> fatal: '/home/artturin/gitsig@ns.nvim' does not appear to be a git repository
gitsig-ns.nvim> fatal: Could not read from remote repository.
gitsig-ns.nvim> Please make sure you have the correct access rights
gitsig-ns.nvim> and the repository exists.
gitsig-ns.nvim> + return 1
gitsig-ns.nvim> + checkout_hash '' HEAD
gitsig-ns.nvim> + local hash=
gitsig-ns.nvim> + local ref=HEAD
gitsig-ns.nvim> + test -z ''
gitsig-ns.nvim> ++ hash_from_ref HEAD
gitsig-ns.nvim> ++ local ref=HEAD
gitsig-ns.nvim> ++ git ls-remote origin
gitsig-ns.nvim> ++ sed -n '\,\tHEAD, { s,\(.*\)\t\(.*\),\1,; p; q}'
gitsig-ns.nvim> fatal: '/home/artturin/gitsig@ns.nvim' does not appear to be a git repository
gitsig-ns.nvim> fatal: Could not read from remote repository.
gitsig-ns.nvim> Please make sure you have the correct access rights
gitsig-ns.nvim> and the repository exists.
gitsig-ns.nvim> + hash=
gitsig-ns.nvim> + clean_git fetch --progress --depth=1 origin ''
gitsig-ns.nvim> + git fetch --progress --depth=1 origin ''
gitsig-ns.nvim> fatal: '/home/artturin/gitsig@ns.nvim' does not appear to be a git repository
gitsig-ns.nvim> fatal: Could not read from remote repository.
gitsig-ns.nvim> Please make sure you have the correct access rights
gitsig-ns.nvim> and the repository exists.
gitsig-ns.nvim> + clean_git fetch -t --progress origin
gitsig-ns.nvim> + git fetch -t --progress origin
gitsig-ns.nvim> fatal: '/home/artturin/gitsig@ns.nvim' does not appear to be a git repository
gitsig-ns.nvim> fatal: Could not read from remote repository.
gitsig-ns.nvim> Please make sure you have the correct access rights
gitsig-ns.nvim> and the repository exists.
gitsig-ns.nvim> + return 1
gitsig-ns.nvim> + echo 'Unable to checkout HEAD from file:///home/artturin/gitsig@ns.nvim.'
gitsig-ns.nvim> Unable to checkout HEAD from file:///home/artturin/gitsig@ns.nvim.
gitsig-ns.nvim> + exit 1
gitsig-ns.nvim> + run_exit_handlers
gitsig-ns.nvim> + exit_status=1
```

patch to add `-x`

```patch
diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 4e6f25b8dd7..cc5d8d5ec00 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -1,6 +1,7 @@
 #! /usr/bin/env bash
 
 set -e -o pipefail
+set -x
 
 url=
 rev=
```

i just renamed a random git repo to contain a `@`
