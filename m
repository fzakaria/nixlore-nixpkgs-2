From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: 1.1.1 -> 1.2.0
Date: Tue, 07 Sep 2021 00:00:08 +0000
Message-ID: <136892.c913903258@nixpkgs.nixlore.dev>
In-Reply-To: <136892@nixpkgs.nixlore.dev>
References: <136892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136892#issuecomment-913903258
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several failures on macos at least, most stemming from:

```
builder for '/nix/store/wq0ckyaki9vall50m805w6c7hg8zszb0-python3.8-pygit2-1.6.1.drv' failed with exit code 1; last 10 log lines:
  creating build/temp.macosx-10.6-x86_64-3.8/src
  clang -Wno-unused-result -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -I/usr/local/include -I/nix/store/rmyr7l7yng5scn7n88nnb8fqirs2121p-python3-3.8.11/include/python3.8 -c src/blob.c -o build/temp.macosx-10.6-x86_64-3.8/src/blob.o
  clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
  In file included from src/blob.c:30:
  In file included from src/blob.h:34:
  src/types.h:36:2: error: You need a compatible libgit2 version (1.1.x)
  #error You need a compatible libgit2 version (1.1.x)
   ^
  1 error generated.
  error: command 'clang' failed with exit status 1
```
