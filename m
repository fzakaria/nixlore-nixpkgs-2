From: "aquarial" <aquarial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] redshift-plasma-applet: update patchPhase to fix manual updates, don't use upstream
Date: Wed, 21 Oct 2020 20:12:47 +0000
Message-ID: <101279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101279
X-GitHub-Login: aquarial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to patch every `redshift` to `${redshift }/bin/redshift` so
Nix can use the right binary. Current patch misses one.

Upstream applied https://invent.kde.org/plasma/plasma-redshift-control/-/commit/898c3a4cfc6c317915f1e664078d8606497c4049 to add `-P` to onetime color settings on redshift version >= 1.12

Since nixpkgs uses 1.12, and upstream seems to break manually toggling the applet off, I applied this fix inline in the patches, and took note of it.

I tested this with a local override, and it works on NixOS+KDE

###### Motivation for this change

Issue https://github.com/NixOS/nixpkgs/issues/83250 has been a large blocker from me using NixOS more. I finally dove into fix it.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101279
base-commit: a3b1b42d32ef0ace52ba0a30dd155f6036b10a38
