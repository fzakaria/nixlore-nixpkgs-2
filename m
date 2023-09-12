From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: shallow clone for submodules
Date: Tue, 12 Sep 2023 06:52:57 +0000
Message-ID: <254172.c1715105462@nixpkgs.nixlore.dev>
In-Reply-To: <254172@nixpkgs.nixlore.dev>
References: <254172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254172#issuecomment-1715105462
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to be `leaveDotGit`. It can be reproduced like this.

```bash
$ nix-prefetch-git --url https://github.com/pineapplehunter/nix-test-repo-with-submodule --rev 26473335b84ead88ee0a3b649b1c7fa4a91cfd4a --fetch-submodules --leave-dotGit
Initialized empty Git repository in /tmp/git-checkout-tmp-dohXPkOr/nix-test-repo-with-submodule-2647333/.git/
remote: Enumerating objects: 4, done.
remote: Counting objects: 100% (4/4), done.
remote: Compressing objects: 100% (3/3), done.
remote: Total 4 (delta 0), reused 4 (delta 0), pack-reused 0
Unpacking objects: 100% (4/4), 416 bytes | 416.00 KiB/s, done.
From https://github.com/pineapplehunter/nix-test-repo-with-submodule
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Submodule 'nix-test-repo-submodule' (https://github.com/pineapplehunter/nix-test-repo-submodule.git) registered for path 'nix-test-repo-submodule'
Cloning into '/tmp/git-checkout-tmp-dohXPkOr/nix-test-repo-with-submodule-2647333/nix-test-repo-submodule'...
Submodule path 'nix-test-repo-submodule': checked out '3223dfc5e18f5c15e0cb26ea7bdf5f12d215619b'
Enumerating objects: 4, done.
Counting objects: 100% (4/4), done.
Compressing objects: 100% (3/3), done.
Writing objects: 100% (4/4), done.
Total 4 (delta 0), reused 0 (delta 0), pack-reused 0
Enumerating objects: 4, done.
Nothing new to pack.
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
```
