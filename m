From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] polymake: 3.2.rc4 -> 4.4
Date: Sun, 25 Jul 2021 16:31:06 +0000
Message-ID: <131493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131493
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Polymake 3.2 fails to compile:
```
build/polymake-3.2/lib/core/src/perl/RefHash.xxs: In function 'OP* pm::perl::glue::{anonymous}::intercept_pp_keys(PerlInterpreter*)':
/build/polymake-3.2/lib/core/src/perl/RefHash.xxs:384:15: error: 'Perl_pp_keys' was not declared in this scope; did you mean 'Perl_pp_akeys'?
  384 |       OP* ret=Perl_pp_keys(aTHX);
      |               ^~~~~~~~~~~~
      |               Perl_pp_akeys
/build/polymake-3.2/lib/core/src/perl/RefHash.xxs:392:11: error: 'Perl_pp_keys' was not declared in this scope; did you mean 'Perl_pp_akeys'?
  392 |    return Perl_pp_keys(aTHX);
      |           ^~~~~~~~~~~~
      |           Perl_pp_akeys
/build/polymake-3.2/lib/core/src/perl/RefHash.xxs: In function 'OP* pm::perl::glue::{anonymous}::pp_rv2hv_ref_retrieve(PerlInterpreter*)':
/build/polymake-3.2/lib/core/src/perl/RefHash.xxs:521:12: error: 'Perl_pp_rv2hv' was not declared in this scope; did you mean 'Perl_pp_rv2sv'?
  521 |    OP *ret=Perl_pp_rv2hv(aTHX);
      |            ^~~~~~~~~~~~~
      |            Perl_pp_rv2sv
/build/polymake-3.2/lib/core/src/perl/RefHash.xxs: In function 'OP* pm::perl::glue::{anonymous}::intercept_pp_rv2hv(PerlInterpreter*)':
/build/polymake-3.2/lib/core/src/perl/RefHash.xxs:546:16: error: 'Perl_pp_rv2hv' was not declared in this scope; did you mean 'Perl_pp_rv2sv'?
  546 |          PL_op=Perl_pp_rv2hv(aTHX);
      |                ^~~~~~~~~~~~~
      |                Perl_pp_rv2sv
/build/polymake-3.2/lib/core/src/perl/RefHash.xxs:566:20: error: 'Perl_pp_rv2hv' was not declared in this scope; did you mean 'Perl_pp_rv2sv'?
  566 |             return Perl_pp_rv2hv(aTHX);
      |                    ^~~~~~~~~~~~~
      |                    Perl_pp_rv2sv
/build/polymake-3.2/lib/core/src/perl/RefHash.xxs:570:7: error: 'Perl_pp_rv2hv' was not declared in this scope; did you mean 'Perl_pp_rv2sv'?
  570 |       Perl_pp_rv2hv(aTHX);               // get the hash
      |       ^~~~~~~~~~~~~
      |       Perl_pp_rv2sv
/build/polymake-3.2/lib/core/src/perl/RefHash.xxs:577:11: error: 'Perl_pp_rv2hv' was not declared in this scope; did you mean 'Perl_pp_rv2sv'?
  577 |    return Perl_pp_rv2hv(aTHX);
      |           ^~~~~~~~~~~~~
      |           Perl_pp_rv2sv
```
The new version, 4.4, works fine.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131493
base-commit: 3f83a7d988ee35b8682840b82642ab02035eab52
