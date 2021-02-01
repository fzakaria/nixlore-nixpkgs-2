From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 01 Feb 2021 13:46:44 +0000
Message-ID: <105439.c770868432@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-770868432
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avdv Unfortunately, it doesn't seem so easy to test.

```
❯ cat foo.cc && nix run nixpkgs.llvmPackages_6.clang-unwrapped -c clang -c foo.cc && ls -la foo.o && rm foo.o
namespace test {
  extern thread_local int foo;
}
-rw-r--r--  1 groodt  wheel  200  2 Feb 00:38 foo.o

/tmp
❯ cat foo.cc && nix run nixpkgs.llvmPackages_7.clang-unwrapped -c clang -c foo.cc && ls -la foo.o && rm foo.o
namespace test {
  extern thread_local int foo;
}
-rw-r--r--  1 groodt  wheel  200  2 Feb 00:39 foo.o
```

That example isn't running with the exact same version of nixpkgs as this PR, but it appears to demonstrate that both clang6 and clang7 from nixpkgs can handle `thread_local`.

Just for curiousity, here is what the output of the built-in Apple toolchains does.

```
/tmp
❯ cat foo.cc && clang++ --version && clang++ -c foo.cc && ls -la foo.o && rm foo.o
namespace test {
  extern thread_local int foo;
}
Apple clang version 12.0.0 (clang-1200.0.32.27)
Target: x86_64-apple-darwin19.6.0
Thread model: posix
InstalledDir: /Library/Developer/CommandLineTools/usr/bin
foo.cc:2:10: error: unknown type name 'thread_local'
  extern thread_local int foo;
         ^
1 error generated.

/tmp
❯ cat foo.cc && clang++ --version && clang++ -std=c++11 -c foo.cc && ls -la foo.o && rm foo.o
namespace test {
  extern thread_local int foo;
}
Apple clang version 12.0.0 (clang-1200.0.32.27)
Target: x86_64-apple-darwin19.6.0
Thread model: posix
InstalledDir: /Library/Developer/CommandLineTools/usr/bin
-rw-r--r--  1 groodt  wheel  208  2 Feb 00:45 foo.o
```

I don't know exactly what that means, but I think it means something really complex is going on with the setup of the tools in this derivation. 😂 

Maybe we should just try bring the change to xcode_locator.m into this PR. I think it will resolve the issues and we can ask @divanorama to do the same in the Bazel 4.0.0 PR.
