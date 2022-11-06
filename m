From: "noughtmare" <noughtmare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell-language-server 9.4.2 GHC ABIs don't match!
Date: Sun, 06 Nov 2022 10:57:50 +0000
Message-ID: <199834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199834
X-GitHub-Login: noughtmare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Using `haskell.compiler.ghc94` and `(haskell-language-server.override { supportedGhcVersions = ["94"]; })` causes this error at run time:
```
GHC ABIs don't match!

Expected: Cabal-3.8.1.0:04d4fad150979a6c7cf5302da1f6fd9d Cabal-syntax-3.8.1.0:9a12615e234fc3f546c7251d73f2ab3a a631d43e20a2f4fc662da74caab093d7 array-0.5.4.0:30c8c4ffcdc780396286a6d41b2304bd base-4.17.0.0:12c476fe0e9113e59bdd0dde591e4214 binary-0.8.9.1:e15761f8c7ffb13218d247a588bf0ba2 bytestring-0.11.3.1:4902dde41c6795e60a6012c61d35f336 containers-0.6.6:f772e5d14daabce963210f9a968d722a deepseq-1.4.8.0:0528103e83ff62e193bf8283725161ca directory-1.3.7.1:8be0cbea4a6d18f2f9b63d92f638da28 exceptions-0.10.5:501c4bb9866468bb26507e28239bd869 filepath-1.4.2.2:1c999c97760c9eff84c436d3215291c5 ghc-9.4.2:6dbe79baccd154583531c4176deb169b ghc-bignum-1.3:3fce8578280575d96d15908d9c9f7ca8 ghc-boot-9.4.2:d6bd98c8cf7e04e8402e7e6586017bf2 ghc-boot-th-9.4.2:56741e82384f3c212a601e454a0f7ca8 ghc-compact-0.1.0.0:bc91a66f65362627f6d371e5f38f3cf3 ghc-heap-9.4.2:a98cffa0c94ae48a6f5a6bf39c20ba95 ghc-prim-0.9.0:0f898517fe66e67fc27305ea3b6dbc1d ghci-9.4.2:43cb1f03fef0c9ac897a56493b8b801d haskeline-0.8.2:4f98dd943259d5ba0ba5e7e18030ea76 hpc-0.6.1.0:881ab7d722499bf19314062772642c33 integer-gmp-1.1:f0b91ee416150702b52360c8fe7812ad libiserv-9.4.2:7ab9d9767fb3314138b6e254fbfe40ed mtl-2.2.2:93f30da6a75041bbc5783b68791c1f4b parsec-3.1.15.0:0c423ddd95b13a837dd2d4a49047176c pretty-1.1.3.6:11e8e805951502cf4f52ffb6e275b352 process-1.6.15.0:4af1dd32d2f4f982720c34f74711c79a rts-1.0.2: stm-2.5.1.0:d4c22fbf2bc97f71fff4e241bfb3bf33 system-cxx-std-lib-1.0:00000000000000000000000000000000 template-haskell-2.19.0.0:f57c7ee2fea5f735b9020550eddcb4b4 terminfo-0.4.1.5:b7a84ecc300090222ed603a235ccb3c8 text-2.0.1:375b73f4268de287a3d95e7ab8d9d021 time-1.12.2:ef7a4065c484a05843e491f6f52a58e9 transformers-0.5.6.2:bf526ea3095489c96b9cb9adc6306ef2 unix-2.7.3:2c2f9d89707759cec5ca25146375be48 xhtml-3000.2.2.1:14141ad7f94463c9ad3477f97267a330
Got:      Cabal-3.8.1.0:04d4fad150979a6c7cf5302da1f6fd9d Cabal-syntax-3.8.1.0:a631d43e20a2f4fc662da74caab093d7 array-0.5.4.0:30c8c4ffcdc780396286a6d41b2304bd base-4.17.0.0:12c476fe0e9113e59bdd0dde591e4214 binary-0.8.9.1:e15761f8c7ffb13218d247a588bf0ba2 bytestring-0.11.3.1:4902dde41c6795e60a6012c61d35f336 containers-0.6.6:f772e5d14daabce963210f9a968d722a deepseq-1.4.8.0:0528103e83ff62e193bf8283725161ca directory-1.3.7.1:8be0cbea4a6d18f2f9b63d92f638da28 exceptions-0.10.5:501c4bb9866468bb26507e28239bd869 filepath-1.4.2.2:1c999c97760c9eff84c436d3215291c5 ghc-9.4.2:6dbe79baccd154583531c4176deb169b ghc-bignum-1.3:3fce8578280575d96d15908d9c9f7ca8 ghc-boot-9.4.2:d6bd98c8cf7e04e8402e7e6586017bf2 ghc-boot-th-9.4.2:56741e82384f3c212a601e454a0f7ca8 ghc-compact-0.1.0.0:bc91a66f65362627f6d371e5f38f3cf3 ghc-heap-9.4.2:a98cffa0c94ae48a6f5a6bf39c20ba95 ghc-prim-0.9.0:0f898517fe66e67fc27305ea3b6dbc1d ghci-9.4.2:43cb1f03fef0c9ac897a56493b8b801d haskeline-0.8.2:4f98dd943259d5ba0ba5e7e18030ea76 hpc-0.6.1.0:881ab7d722499bf19314062772642c33 integer-gmp-1.1:f0b91ee416150702b52360c8fe7812ad libiserv-9.4.2:7ab9d9767fb3314138b6e254fbfe40ed mtl-2.2.2:93f30da6a75041bbc5783b68791c1f4b parsec-3.1.15.0:0c423ddd95b13a837dd2d4a49047176c pretty-1.1.3.6:11e8e805951502cf4f52ffb6e275b352 process-1.6.15.0:4af1dd32d2f4f982720c34f74711c79a rts-1.0.2: stm-2.5.1.0:d4c22fbf2bc97f71fff4e241bfb3bf33 system-cxx-std-lib-1.0:00000000000000000000000000000000 template-haskell-2.19.0.0:f57c7ee2fea5f735b9020550eddcb4b4 terminfo-0.4.1.5:b7a84ecc300090222ed603a235ccb3c8 text-2.0.1:375b73f4268de287a3d95e7ab8d9d021 time-1.12.2:ef7a4065c484a05843e491f6f52a58e9 transformers-0.5.6.2:bf526ea3095489c96b9cb9adc6306ef2 unix-2.7.3:2c2f9d89707759cec5ca25146375be48 xhtml-3000.2.2.1:14141ad7f94463c9ad3477f97267a330
```
### Steps To Reproduce

Run this shell:
```
with import <nixos-unstable> {};

mkShell {
  nativeBuildInputs = [
    haskell.compiler.ghc94
    (haskell-language-server.override { supportedGhcVersions = ["94"]; }) 
  ];
}
```
With this version of nixos-unstable:
```
$ nix-instantiate --eval -E '(import <nixos-unstable> {}).lib.version'
"22.11pre423448.a2a777538d9"
```
And then:
```
$ haskell-language-server-wrapper
```
That will give the error message I listed above.

### Expected behavior

The haskell-language-server-wrapper script should run without issues.

### Notify maintainers

@maralorn

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.76, NixOS, 22.05 (Quokka), 22.05.3954.4f09cfce9c1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199834
