From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Support iOS 13 in cross
Date: Sat, 19 Sep 2020 08:57:58 +0000
Message-ID: <93596.c695186910@nixpkgs.nixlore.dev>
In-Reply-To: <93596@nixpkgs.nixlore.dev>
References: <93596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93596#issuecomment-695186910
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cctools bump seems to have added a [warning](https://github.com/tpoechtrager/cctools-port/blob/6c438753d2252274678d3e0839270045698c159b/cctools/ld64/src/ld/Options.cpp#L3213-L3214) on linking:

```
$ nix-shell ~/src/nixpkgs-staging -A hello --run 'clang -v -x c -o /dev/null /dev/null'  2>&1 | grep warning
ld: warning: passed two min versions (10.12.0, 10.12) for platform macOS. Using 10.12.
```

This warning seems harmless enough, but ruby's configure script treats this as a problem with `LDFLAGS`.
```
$ nix-build -A ruby
[...]
checking whether LDFLAGS is valid... no
configure: error: something wrong with LDFLAGS=""
builder for '/nix/store/2b4wc2navpjw3hm4aijyhsqrfc3yzav9-ruby-2.6.6.drv' failed with exit code 1
```

As pointed out in the thread above, clang [adds version args](https://github.com/llvm/llvm-project/blob/4856a9330ee01d30e9e11b6c2f991662b4c04b07/clang/lib/Driver/ToolChains/Darwin.cpp#L2165-L2187) when calling the linker, which duplicates the flags set in `${darwin.binutils}/nix-support/libc-ldflags-before` and causes the warning.

Just as a test, reverting 3c6bd61560d042ce1e366989b92b615dfa1dffb3 is sufficient to build ruby.
