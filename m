From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: add version check to passthru.tests
Date: Sun, 25 Apr 2021 21:32:58 +0000
Message-ID: <119636.c826393354@nixpkgs.nixlore.dev>
In-Reply-To: <119636@nixpkgs.nixlore.dev>
References: <119636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119636#issuecomment-826393354
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, not sure if i'm doing something wrong or if nixpkgs-review has issues

```
[davidak@gaming:~/code/nixpkgs]$ nix run -f channel:nixos-unstable nixpkgs-review -c nixpkgs-review pr --post-result --token ***** 119636 -p seaweedfs.tests
[16.7 MiB DL]
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/119636/head:refs/nixpkgs-review/1
remote: Enumerating objects: 1629, done.
remote: Counting objects: 100% (865/865), done.
remote: Compressing objects: 100% (18/18), done.
remote: Total 1629 (delta 853), reused 849 (delta 847), pack-reused 764
Receiving objects: 100% (1629/1629), 1.13 MiB | 2.68 MiB/s, done.
Resolving deltas: 100% (1157/1157), completed with 362 local objects.
From https://github.com/NixOS/nixpkgs
   5d41312d331..14f65f0dc59  master                -> refs/nixpkgs-review/0
 + 88535b695c3...4fe52810ad5 refs/pull/119636/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/davidak/.cache/nixpkgs-review/pr-119636/nixpkgs 14f65f0dc595d132a4ec6f9e6cd604e04d0a2033
Preparing worktree (detached HEAD 14f65f0dc59)
Updating files: 100% (25651/25651), done.
HEAD is now at 14f65f0dc59 Merge pull request #116365 from omasanori/sage-9.3
$ nix-env --option system x86_64-linux -f /home/davidak/.cache/nixpkgs-review/pr-119636/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 4fe52810ad52f6af84531727204d9f636f3cec46
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/davidak/.cache/nixpkgs-review/pr-119636/nixpkgs -qaP --xml --out-path --show-trace --meta
error: cannot coerce a set to a string

       at /nix/store/pazb6bdswz7g84pm801zx7pigbpcw9l7-nixpkgs-review-2.6.0/lib/python3.8/site-packages/nixpkgs_review/nix/evalAttrs.nix:12:35:

           11|     pkg = lib.attrByPath attrPath null pkgs;
           12|     maybePath = builtins.tryEval "${pkg}";
             |                                   ^
           13|   in rec {
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --expr (import /nix/store/pazb6bdswz7g84pm801zx7pigbpcw9l7-nixpkgs-review-2.6.0/lib/python3.8/site-packages/nixpkgs_review/nix/evalAttrs.nix /tmp/tmpzg1rbnza) failed to run, /tmp/tmpzg1rbnza was stored inspection
https://github.com/NixOS/nixpkgs/pull/119636 failed to build
$ git worktree prune
```

@raboof did the test run for you?
