From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [haskell-updates] Packages fail with a linker error on darwin
Date: Fri, 31 Dec 2021 02:44:45 +0000
Message-ID: <152859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152859
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several Haskell packages fail with
```
ld: in /nix/store/dm5wmj1k92jxs6w78548x648nn5gyfds-http-client-tls-0.3.5.3/lib/ghc-8.10.7/x86_64-osx-ghc-8.10.7/http-client-tls-0.3.5.3-3jOEYa4lgKaExeUduTGzPs/libHShttp-client-tls-0.3.5.3-3jOEYa4lgKaExeUduTGzPs.a(TLS.o), in section __TEXT,__text reloc 505: X86_64_RELOC_UNSIGNED following a X86_64_RELOC_SUBTRACTOR must have same r_length
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
`cc' failed in phase `Linker'. (Exit code: 1)
```

examples:
* pandoc https://hydra.nixos.org/build/162563493
* haskellPackages.DAV https://hydra.nixos.org/build/162559909
* haskellPackages.hpack https://hydra.nixos.org/build/162564949

Bisecting points to a3b6030765dc90d19928627117c0fe7a8a847b22 as the first bad commit

Also see https://github.com/NixOS/nixpkgs/pull/152408#issuecomment-1003231393

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152859
