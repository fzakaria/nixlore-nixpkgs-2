From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] smartmontools: drop mailutils dependency by default
Date: Tue, 16 Feb 2021 13:07:00 +0000
Message-ID: <113303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113303
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
mailutils somehow depends on OpenSSL 1.0.2 on macOS, which is marked as insecure and thus prevents this package from being built on Hydra. Excluding it by default should re-enable binary builds for users who don't need the email feature.

This change is unlikely to be a disruptive one. The mailutils dependency is supplemental and is either omitted or optional on Arch[1], Debian[2], Fedora[3], and Homebrew[4]. It isn't strictly a build time dependency either, so it could be picked up from the runtime PATH even we drop the build time dependency.

This change also makes the dependance on inetutils optional. inetutils is needed for the 'hostname' command, and is only used for providing email support.

[1]: https://archlinux.org/packages/extra/x86_64/smartmontools/
[2]: https://sources.debian.org/src/smartmontools/7.2-1/debian/control/
[3]: https://src.fedoraproject.org/rpms/smartmontools/blob/rawhide/f/smartmontools.spec
[4]: https://github.com/Homebrew/homebrew-core/blob/master/Formula/smartmontools.rb

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Impact on package closure size
Before: 193.1 MB
After: 9.9 MB

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113303
base-commit: 24f8d1083b3f1dde824f00f3781d935c5280cf4d
