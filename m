From: "samhh" <samhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot run test with raw-strings-qq - GHC 8.10.7, nixpkgs unstable
Date: Tue, 19 Apr 2022 13:29:04 +0000
Message-ID: <169332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169332
X-GitHub-Login: samhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`undefined symbol: __libc_siglongjmp, version GLIBC_PRIVATE` running `cabal test` with a particular test dependency, `raw-strings-qq`.

### Steps To Reproduce

[Repro repo](https://git.sr.ht/~samhh/nix-qq-repro). Per the README there it only happens with GHC 8.10.7, not 9.0.2.

### Expected behavior

`cabal test` should work. I believe it did for me previously on 21.11. It worked for someone else on IRC on an unspecified stable channel but likewise not on unstable.

### Additional context

nixpkgs unstable `ff9efb0724de5ae0f9db9df2debefced7eb1571d`. Similarly recent Cabal database. Dependencies managed by Cabal, not Nix.

### Notify maintainers

Recent activity in `hackage-packages.nix`: @sternenseemann @gebner @maralorn 

### Metadata

```console
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.2, NixOS, 22.05 (Quokka), 22.05.20220413.ff9efb0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - channels(sam): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169332
