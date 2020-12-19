From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libsmartcols: init at v2.36.1
Date: Sat, 19 Dec 2020 17:28:56 +0000
Message-ID: <107207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107207
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A requirement for an upcoming package I'm working on (microdnf/libdnf)

This library is a bit weird in that it's part of a different repo (https://github.com/karelzak/util-linux/tree/master/libsmartcols).
That being said, it compiles, I was able to use it as a dependency for libdnf and the build output looks complete (this one s on darwin, hence the dylib):
```
% find /nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/bin
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/include
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/include/libsmartcols
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/include/libsmartcols/libsmartcols.h
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/sbin
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/lib
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/lib/pkgconfig
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/lib/pkgconfig/smartcols.pc
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/lib/libsmartcols.1.dylib
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/lib/libsmartcols.la
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/lib/libsmartcols.dylib
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/share
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/share/man
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/share/man/man5
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/share/man/man5/terminal-colors.d.5.gz
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/share/man/man3
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/share/man/man8
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/share/man/man1
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/share/bash-completion
/nix/store/c0fsi4h9n9yiapwzayx2ac78wvbiqwa7-libsmartcols/share/bash-completion/completions
```

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107207
base-commit: 8aaf788e34e2c782a73935f14626ccc78238551e
