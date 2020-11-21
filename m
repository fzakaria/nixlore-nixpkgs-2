From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Sat, 21 Nov 2020 05:42:49 +0000
Message-ID: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me and is ready for review.

###### Motivation for this change
Add a `public-inbox` NixOS service.

###### Things done
- [X] Update to latest release of `public-inbox` (1.8.0), removing old Nixpkgs patches (merged since).
- [X] Work upon @alyssais 's https://github.com/NixOS/nixpkgs/pull/77450 using [RFC0042](https://github.com/NixOS/rfcs/pull/42) and [freeform modules](https://nixos.org/manual/nixos/stable/index.html#sec-freeform-modules).
- [X] Enable `InlineC`.
- [X] Secure the `systemd` services :
```
# systemd-analyze security | grep public-inbox
public-inbox-httpd.service                0.6 SAFE      😀    
public-inbox-imapd.service                0.6 SAFE      😀
public-inbox-nntpd.service                0.6 SAFE      😀    
```
- [X] Support enabling `systemd-confinement` for the services.
- [X] Add myself as maintainer to both the package and the service.
- [X] Use `generators.toGitINI` and introduce a `formats.gitIni`.
- [X] Add `nixos/tests/public-inbox.nix`.
- [X] Add option `services.public-inbox.postfix.enable` for configuring `postfix` using a dedicated transport, and support `recipientDelimiter`. No longer use a `.forward` file.
- [ ] Adding a release note (not sure if I should).

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Ping @alyssais, @catern, @spacekookie

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104457
base-commit: 143aa3e88ca9250520d323083191bdc91fb79ad7
