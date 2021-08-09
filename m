From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs-16_x: 16.5.0 -> 16.6.1
Date: Mon, 09 Aug 2021 04:14:16 +0000
Message-ID: <133214.c894938407@nixpkgs.nixlore.dev>
In-Reply-To: <133214@nixpkgs.nixlore.dev>
References: <133214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133214#issuecomment-894938407
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The logs are not very verbose. 
There are two problems
```
WARNING: C++ compiler (CXX=clang++, 7.1.0) too old, need g++ 8.3.0 or clang++ 8.0.0
```
There is an effort at the moment to update the llvm to version 11 but that might still take some time.

The other problem didn't show, but it's here in the code
https://github.com/nodejs/node/blob/e83c8aef4b787b531f23ad7abb498fe81db5ee83/deps/v8/src/libplatform/tracing/recorder.h#L17
this header is not available on apple_sdk prior to version 11 I think. So this will probably still fail.

Thank you for the PR though!
