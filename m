From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkg-review is erroring undefined variable 'TestMore'
Date: Tue, 10 May 2022 20:39:41 +0000
Message-ID: <172382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172382
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

nixpkgs-review stopped working on recent branches, I didn't update nixpkgs-review before it break so I assume something internal in nixpkgs has been broken.

### Steps To Reproduce
Steps to reproduce the behavior:
`nixpkgs-review pr 172373` or `nixpkgs-review pr 172377`

there is a build failure related to hydra

Long output of the failure
```
$ nix-env --option system x86_64-linux -f /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs -qaP --xml --out-path --show-trace
error: undefined variable 'TestMore'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/pkgs/development/tools/misc/hydra/common.nix:84:9:

           83|         Test2Harness
           84|         TestMore
             |         ^
           85|         TestPostgreSQL

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:97:27:

           96|                       y = if elem x acc then [] else [x];
           97|                   in y ++ go (tail xs) (y ++ acc);
             |                           ^
           98|     in go inputList acc;

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:98:8:

           97|                   in y ++ go (tail xs) (y ++ acc);
           98|     in go inputList acc;
             |        ^
           99|

       … while evaluating 'uniqList'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:91:14:

           90|   # This function has O(n^2) performance.
           91|   uniqList = { inputList, acc ? [] }:
             |              ^
           92|     let go = xs: acc:

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:153:24:

          152|                       acc'
          153|                       (uniqList { inputList = (maybeAttrNullable "propagatedBuildInputs" [] y)
             |                        ^
          154|                                            ++ (maybeAttrNullable "propagatedNativeBuildInputs" [] y)

       … while evaluating 'innerClosePropagation'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:143:32:

          142|
          143|   innerClosePropagation = acc: xs:
             |                                ^
          144|     if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:151:21:

          150|             else let acc' = [y] ++ acc;
          151|                  in innerClosePropagation
             |                     ^
          152|                       acc'

       … while evaluating 'innerClosePropagation'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:143:32:

          142|
          143|   innerClosePropagation = acc: xs:
             |                                ^
          144|     if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:160:52:

          159|
          160|   closePropagation = list: (uniqList {inputList = (innerClosePropagation [] list);});
             |                                                    ^
          161|

       … while evaluating 'go'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:92:18:

           91|   uniqList = { inputList, acc ? [] }:
           92|     let go = xs: acc:
             |                  ^
           93|              if xs == []

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:98:8:

           97|                   in y ++ go (tail xs) (y ++ acc);
           98|     in go inputList acc;
             |        ^
           99|

       … while evaluating 'uniqList'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:91:14:

           90|   # This function has O(n^2) performance.
           91|   uniqList = { inputList, acc ? [] }:
             |              ^
           92|     let go = xs: acc:

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:160:29:

          159|
          160|   closePropagation = list: (uniqList {inputList = (innerClosePropagation [] list);});
             |                             ^
          161|

       … while evaluating 'closePropagation'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/lib/deprecated.nix:160:22:

          159|
          160|   closePropagation = list: (uniqList {inputList = (innerClosePropagation [] list);});
             |                      ^
          161|

       … from call site

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/pkgs/development/tools/misc/hydra/common.nix:25:32:

           24|     name = "hydra-perl-deps";
           25|     paths = with perlPackages; lib.closePropagation
             |                                ^
           26|       [ ModulePluggable

       … while evaluating the attribute 'passAsFile'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/pkgs/build-support/buildenv/default.nix:77:5:

           76|     # XXX: The size is somewhat arbitrary
           77|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |     ^
           78|   }

       … while evaluating the attribute 'passAsFile' of the derivation 'hydra-perl-deps'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while evaluating the attribute 'buildInputs' of the derivation 'hydra-2022-02-07'

       at /home/solene/.cache/nixpkgs-review/pr-172373/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while querying the derivation named 'hydra-2022-02-07'
```
### Expected behavior

it shouldn't fail

### Notify maintainers

@Mic92 @SuperSandro2000

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.36, NixOS, 22.05 (Quokka), 22.05.20220505.c777cdf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172382
