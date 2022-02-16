From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Python updates 2022-02-15
Date: Wed, 16 Feb 2022 21:18:48 +0000
Message-ID: <160067.c1042319931@nixpkgs.nixlore.dev>
In-Reply-To: <160067@nixpkgs.nixlore.dev>
References: <160067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160067#issuecomment-1042319931
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:
```
python/_brotli.cc:5:10: fatal error: 'vector' file not found
#include <vector>
         ^~~~~~~~
1 error generated.
error: command '/nix/store/18i795dcmzx2jlc7560nf65qybp0y41p-clang-wrapper-11.1.0/bin/clang' failed with exit code 1
builder for '/nix/store/nrwlr2r5j85w2armqm1qhbabbmckipzw-python3.9-brotli-1.0.9.drv' failed with exit code 1
```
appears to be caused by the setuptools bump.

Edit: similar failure for `protobuf`:
```
building 'google.protobuf.pyext._message' extension
clang-11: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
In file included from google/protobuf/pyext/descriptor.cc:33:
In file included from ./google/protobuf/pyext/descriptor.h:39:
../src/google/protobuf/descriptor.h:57:10: fatal error: 'atomic' file not found
#include <atomic>
         ^~~~~~~~
1 error generated.
```
...both google projects
