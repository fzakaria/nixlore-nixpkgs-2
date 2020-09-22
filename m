From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perl-cross: fix . being included in INC
Date: Tue, 22 Sep 2020 13:11:44 +0000
Message-ID: <98466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98466
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perl build with perl-cross had `.` in `@INC`. This sets `-Ddefault_inc_excludes_dot` explicitly when cross compiling to avoid that.
```
$ $(nix-build -A pkgsCross.aarch64-multiplatform.perl)/bin/perl -V | grep -A10 \@INC
  @INC:
    /nix/store/ydwsg1alzk104qpvv7ayrkkbj1b7hyib-perl-5.32.0-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.32.0/aarch64-linux
    /nix/store/ydwsg1alzk104qpvv7ayrkkbj1b7hyib-perl-5.32.0-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.32.0
    /nix/store/ydwsg1alzk104qpvv7ayrkkbj1b7hyib-perl-5.32.0-aarch64-unknown-linux-gnu/lib/perl5/5.32.0/aarch64-linux
    /nix/store/ydwsg1alzk104qpvv7ayrkkbj1b7hyib-perl-5.32.0-aarch64-unknown-linux-gnu/lib/perl5/5.32.0
    .
```
This behaviour can be unsafe:
https://wiki.gentoo.org/wiki/Project:Perl/Dot-In-INC-Removal
https://metacpan.org/pod/release/XSAWYERX/perl-5.26.0-RC2/pod/perldelta.pod#Configuration-and-Compilation

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98466
base-commit: 06b27898a4563ef2e0e653fd78f76b77c31820ff
