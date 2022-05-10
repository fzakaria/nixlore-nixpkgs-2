From: "shanesveller" <shanesveller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfold: 3.0.0 -> 4.0.0
Date: Tue, 10 May 2022 19:21:35 +0000
Message-ID: <172368.c1122774357@nixpkgs.nixlore.dev>
In-Reply-To: <172368@nixpkgs.nixlore.dev>
References: <172368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172368#issuecomment-1122774357
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix shell .#nixpkgs-review --command bash -c "nixpkgs-review pr 172368"` on my Intel Darwin machine was happy, on NixOS 21.11 I get seemingly unrelated errors in the plumbing. If they are indicative of real problems I'm happy to investigate further, but a typical `nix build .#gfold` and poking at `./result/bin/gfold` has a superficially working binary.

Stack trace
```
❯ nix shell .#nixpkgs-review --command bash -c "nixpkgs-review pr 172368"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/172368/head:refs/nixpkgs-review/1
From ssh://github.com/NixOS/nixpkgs
 + 25927e0666e...a0d3550e90f refs/pull/172368/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs 76d686ab981f013ae1bf51a03feb076fa07a90cc
Preparing worktree (detached HEAD 76d686ab981)
Updating files: 100% (30462/30462), done.
HEAD is now at 76d686ab981 Merge pull request #169423 from mweinelt/microcode-intel
$ nix-env --option system x86_64-linux -f /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs -qaP --xml --out-path --show-trace
error: undefined variable 'TestMore'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/pkgs/development/tools/misc/hydra/common.nix:84:9:

           83|         Test2Harness
           84|         TestMore
             |         ^
           85|         TestPostgreSQL

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:98:8:

           97|                   in y ++ go (tail xs) (y ++ acc);
           98|     in go inputList acc;
             |        ^
           99|

       … while evaluating 'uniqList'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:91:14:

           90|   # This function has O(n^2) performance.
           91|   uniqList = { inputList, acc ? [] }:
             |              ^
           92|     let go = xs: acc:

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:153:24:

          152|                       acc'
          153|                       (uniqList { inputList = (maybeAttrNullable "propagatedBuildInputs" [] y)
             |                        ^
          154|                                            ++ (maybeAttrNullable "propagatedNativeBuildInputs" [] y)

       … while evaluating 'innerClosePropagation'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:143:32:

          142|
          143|   innerClosePropagation = acc: xs:
             |                                ^
          144|     if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:151:21:

          150|             else let acc' = [y] ++ acc;
          151|                  in innerClosePropagation
             |                     ^
          152|                       acc'

       … while evaluating 'innerClosePropagation'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:143:32:

          142|
          143|   innerClosePropagation = acc: xs:
             |                                ^
          144|     if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:160:52:

          159|
          160|   closePropagation = list: (uniqList {inputList = (innerClosePropagation [] list);});
             |                                                    ^
          161|

       … while evaluating 'go'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:98:8:

           97|                   in y ++ go (tail xs) (y ++ acc);
           98|     in go inputList acc;
             |        ^
           99|

       … while evaluating 'uniqList'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:91:14:

           90|   # This function has O(n^2) performance.
           91|   uniqList = { inputList, acc ? [] }:
             |              ^
           92|     let go = xs: acc:

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:160:29:

          159|
          160|   closePropagation = list: (uniqList {inputList = (innerClosePropagation [] list);});
             |                             ^
          161|

       … while evaluating 'closePropagation'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/lib/deprecated.nix:160:22:

          159|
          160|   closePropagation = list: (uniqList {inputList = (innerClosePropagation [] list);});
             |                      ^
          161|

       … from call site

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/pkgs/development/tools/misc/hydra/common.nix:25:32:

           24|     name = "hydra-perl-deps";
           25|     paths = with perlPackages; lib.closePropagation
             |                                ^
           26|       [ ModulePluggable

       … while evaluating the attribute 'passAsFile'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/pkgs/build-support/buildenv/default.nix:77:5:

           76|     # XXX: The size is somewhat arbitrary
           77|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |     ^
           78|   }

       … while evaluating the attribute 'passAsFile' of the derivation 'hydra-perl-deps'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while evaluating the attribute 'buildInputs' of the derivation 'hydra-2022-02-07'

       at /home/shane/.cache/nixpkgs-review/pr-172368-6/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while querying the derivation named 'hydra-2022-02-07'
https://github.com/NixOS/nixpkgs/pull/172368 failed to build
$ git worktree prune

```
