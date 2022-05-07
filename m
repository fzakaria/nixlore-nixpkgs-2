From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice 7.1.8.1 fails to build
Date: Sat, 07 May 2022 03:36:53 +0000
Message-ID: <171907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171907
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
setting SOURCE_DATE_EPOCH to timestamp 1638568201 of file libreoffice-7.1.8.1/ChangeLog-translations
unpackPhase completed in 32 seconds
patching sources
applying patch /nix/store/s6d0b5sa3idz164ykdlbyhwv8r65z9ny-skip-failed-test-with-icu70.patch
patching file i18npool/qa/cppunit/test_breakiterator.cxx
Hunk #1 succeeded at 34 (offset -1 lines).
Hunk #2 succeeded at 51 (offset -1 lines).
Hunk #3 succeeded at 837 (offset -6 lines).
applying patch /nix/store/757qs60rlbmwfyc0aadz6q9kznvh800h-poppler-22.03.0.patch
patching file sdext/source/pdfimport/xpdfwrapper/wrapper_gpl.cxx
Hunk #1 succeeded at 119 (offset -19 lines).
Hunk #2 succeeded at 135 (offset -19 lines).
applying patch /nix/store/jn5la8d1brpj9x65c0j51s7rn58cps4p-poppler-22-04-0.patch
patching file sdext/source/pdfimport/xpdfwrapper/pdfioutdev_gpl.cxx
Hunk #1 succeeded at 456 (offset -18 lines).
Hunk #2 succeeded at 483 (offset -18 lines).
Hunk #3 succeeded at 765 (offset -17 lines).
Hunk #4 succeeded at 786 (offset -17 lines).
Hunk #5 FAILED at 837.
1 out of 5 hunks FAILED -- saving rejects to file sdext/source/pdfimport/xpdfwrapper/pdfioutdev_gpl.cxx.rej
error: builder for '/nix/store/0l3ma5w7q137q9k0fc6mrfijnkafmlcc-libreoffice-7.1.8.1.drv' failed with exit code 1;
       last 10 log lines:
       > Hunk #1 succeeded at 119 (offset -19 lines).
       > Hunk #2 succeeded at 135 (offset -19 lines).
       > applying patch /nix/store/jn5la8d1brpj9x65c0j51s7rn58cps4p-poppler-22-04-0.patch
       > patching file sdext/source/pdfimport/xpdfwrapper/pdfioutdev_gpl.cxx
       > Hunk #1 succeeded at 456 (offset -18 lines).
       > Hunk #2 succeeded at 483 (offset -18 lines).
       > Hunk #3 succeeded at 765 (offset -17 lines).
       > Hunk #4 succeeded at 786 (offset -17 lines).
       > Hunk #5 FAILED at 837.
       > 1 out of 5 hunks FAILED -- saving rejects to file sdext/source/pdfimport/xpdfwrapper/pdfioutdev_gpl.cxx.rej
       For full logs, run 'nix log /nix/store/0l3ma5w7q137q9k0fc6mrfijnkafmlcc-libreoffice-7.1.8.1.drv'.
error: 1 dependencies of derivation '/nix/store/vijbii10ng4i5fq6kxkw5hdi3qf42fci-libreoffice-7.1.8.1.drv' failed to build
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.libreoffice`

### Expected behavior
To install normally.

### Additional context
Nixpkgs rev. d59dd43e49f24b58fe8d5ded38cbdf00c3da4dc2

### Notify maintainers

@7c6f434c

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.82-1-lts, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(pablo): `"home-manager"`
 - channels(root): `"nixos-20.09, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171907
