From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python3Packages.rdkit` is broken on aarch64-darwin
Date: Thu, 02 Dec 2021 00:23:36 +0000
Message-ID: <148227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148227
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`python3Packages.rdkit` does not build on aarch64-darwin:
```
/tmp/nix-build-python3.9-rdkit-2020.09.5.drv-0/source/Code/SimDivPickers/catch_tests.cpp:50:3: error: unrecognized instruction mnemonic, did you mean: bit, cnt, hint, ins, not?
  REQUIRE(fps.size() == 1000);
  ^
/nix/store/2hq4dz98zs1izcqmbwl28ygpzr50yp88-catch-1.12.2/include/catch/catch.hpp:11594:25: note: expanded from macro 'REQUIRE'
#define REQUIRE( expr ) INTERNAL_CATCH_TEST( "REQUIRE", Catch::ResultDisposition::Normal, expr  )
                        ^
/nix/store/2hq4dz98zs1izcqmbwl28ygpzr50yp88-catch-1.12.2/include/catch/catch.hpp:2235:9: note: expanded from macro 'INTERNAL_CATCH_TEST'
        INTERNAL_CATCH_REACT( __catchResult ) \
        ^
/nix/store/2hq4dz98zs1izcqmbwl28ygpzr50yp88-catch-1.12.2/include/catch/catch.hpp:2219:44: note: expanded from macro 'INTERNAL_CATCH_REACT'
    if( resultBuilder.shouldDebugBreak() ) CATCH_BREAK_INTO_DEBUGGER(); \
                                           ^
/nix/store/2hq4dz98zs1izcqmbwl28ygpzr50yp88-catch-1.12.2/include/catch/catch.hpp:2155:75: note: expanded from macro 'CATCH_BREAK_INTO_DEBUGGER'
    #define CATCH_BREAK_INTO_DEBUGGER() if( Catch::isDebuggerActive() ) { CATCH_TRAP(); }
                                                                          ^
/nix/store/2hq4dz98zs1izcqmbwl28ygpzr50yp88-catch-1.12.2/include/catch/catch.hpp:2133:38: note: expanded from macro 'CATCH_TRAP'
        #define CATCH_TRAP() __asm__("int $3\n" : : /* NOLINT */ )
                                     ^
<inline asm>:1:2: note: instantiated into assembly here
        int $3
        ^
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix-build -A python3Packages.rdkit` on an `aarch64-darwin` device at commit 0d02ab20287ebf6bbd249ca18a53a3d7952b05e3.

### Expected behavior
Either rdkit build successfully or be marked as broken.

### Screenshots
n/a

### Additional context
It's not clear if this is supported upstream and since these are inline assembly errors it looks like may require upstream support to fully address.

### Notify maintainers

@rmcgibbo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.1.0, macOS 12.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(samuelainsworth): `"darwin, home-manager, nixpkgs-21.11pre330734.5cb226a06c4"`
 - channels(root): `"nixpkgs-21.11pre330734.5cb226a06c4"`
 - nixpkgs: `/Users/samuelainsworth/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.rdkit
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148227
