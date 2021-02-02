From: "lechner" <lechner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wolfssl: 4.5.0 -> 4.6.0
Date: Tue, 02 Feb 2021 23:00:21 +0000
Message-ID: <111687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111687
X-GitHub-Login: lechner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

###### Motivation for this change

I maintain `wolfssl` in Debian. This change will help mitigate CVE-2020-36177.

The configuration parameters were adopted from Debian and may track the ABI for the advertised shared object version more closely.

###### Things done

This configuration builds with `nix-build -A wolfssl` in a fresh `chroot` with Debian unstable. I tested nothing else.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111687
base-commit: c3fbb346ae93c6cef3a460b6f6295573a5eb28f7
