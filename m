From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] dsd: init at 2018-07-01
Date: Mon, 13 Jul 2020 00:44:08 +0000
Message-ID: <93031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93031
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Add a new package, `dsd`, which is a common ham radio library for decoding digital voice:

> DSD is able to decode several digital voice formats from discriminator tap audio and synthesize the decoded speech.

Also add the two required libraries that aren't already in Nixpkgs: `mbelib`, by the same author as `dsd`, and `IT++`, a C++ signal processing library (http://itpp.sourceforge.net/4.3.1/)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Picking a few reviewers for things that are SDR/radio-related:
r? @bjornfor @fpletz @Alkeryn

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93031
base-commit: ea8f8bcc54b65be2bb8defb8ed71a8924fe73521
