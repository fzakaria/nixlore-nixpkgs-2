From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: v8 fails to build on darwin
Date: Mon, 07 Feb 2022 10:38:16 +0000
Message-ID: <158076.c1031319784@nixpkgs.nixlore.dev>
In-Reply-To: <158076@nixpkgs.nixlore.dev>
References: <158076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158076#issuecomment-1031319784
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slow progress forwards, with the following changes:
- "v8_enable_system_instrumentation=false"
- clang base being a merge of stdenv.cc and llvm
the compilation goes further, but fails with:
```
clang++: error: invalid linker name in argument '-fuse-ld=lld'
```
at the `LINK default/bytecode_builtins_list_generator` step.

It looks like lld is not available on macos. There's this similar envoy issue: https://github.com/envoyproxy/envoy/issues/16482#issuecomment-962372629
Unfortunately v8 doesn't expose `use_lld` as a variable. (well... it may be just ignoring it - it exists in the build files) There seems to be a `use_gold` which I tried setting to true, but it still requested lld anyway.

Adding the `lld` package into the mix does not solve the problem - `clang++` still can't use it.
