From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Wed, 31 May 2023 10:33:58 +0000
Message-ID: <233581.c1569937969@nixpkgs.nixlore.dev>
In-Reply-To: <233581@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#issuecomment-1569937969
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nixpkgs-review pr 233581 --extra-nixpkgs-config '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; }' --post-result
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/233581/head:refs/nixpkgs-review/1
$ git worktree add /home/ss/.cache/nixpkgs-review/pr-233581-1/nixpkgs 2b63df0a03510bd9579f9a53cc22f83be97996a3
Preparing worktree (detached HEAD 2b63df0a035)
Updating files: 100% (35411/35411), done.
HEAD is now at 2b63df0a035 modules/sshd: print the offending keys when we detect duplicate sshd keys.
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/ss/.cache/nixpkgs-review/pr-233581-1/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff d07a482f2735a3bb9ca63a3208245381211aa5be
Auto-merging pkgs/development/compilers/cudatoolkit/common.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/ss/.cache/nixpkgs-review/pr-233581-1/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
2 packages added:
mark-for-cudatoolkit-root-hook setup-cuda-paths-hook

1328 packages updated:
...
```

😫 We got to do something about gstreamer already
