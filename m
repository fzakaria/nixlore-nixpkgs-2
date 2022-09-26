From: "denizdogan" <denizdogan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools ld segfaults when linking haskellPackages.Agda (2.6.2 only?)
Date: Mon, 26 Sep 2022 21:49:42 +0000
Message-ID: <149692.c1258673520@nixpkgs.nixlore.dev>
In-Reply-To: <149692@nixpkgs.nixlore.dev>
References: <149692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149692#issuecomment-1258673520
X-GitHub-Login: denizdogan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, this is happening to me too, with Ormolu:

```
[11 of 11] Compiling Main             ( tests/Spec.hs, dist/build/tests/tests-tmp/Main.o, dist/build/tests/tests-tmp/Main.dyn_o )
Linking dist/build/tests/tests ...
/nix/store/48py6zrawzim9ghrnkqwm36jl4j1l23x-clang-wrapper-11.1.0/bin/ld: line 256: 70672 Segmentation fault: 11  /nix/store/5wvlj00dr22ivh210b18ccv1i60h6c1q-cctools-binutils-darwin-949.0.1/bin/ld ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
clang-11: error: linker command failed with exit code 139 (use -v to see invocation)
`cc' failed in phase `Linker'. (Exit code: 139)
```

It's nice that there's the workaround of compiling for x86_64, but is there really no other way?
