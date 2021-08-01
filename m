From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [21.05] rabbitmq-server: add patches for multiple CVEs
Date: Sun, 01 Aug 2021 13:20:27 +0000
Message-ID: <132313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132313
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://nvd.nist.gov/vuln/detail/CVE-2021-22116
https://nvd.nist.gov/vuln/detail/CVE-2021-32718
https://nvd.nist.gov/vuln/detail/CVE-2021-32719

(ignoring CVE-2021-22117 as it is only related to the windows installer)

CVE-2021-32718 and CVE-2021-32719 are trivial patches, and I'm confident in the CVE-2021-22116 patch's validity mostly because debian use basically the exact same patch against 3.6.6 without apparent issues.

Why not just bump to >=3.8.18? Looking at the release notes (https://www.rabbitmq.com/changelog.html) reveals that despite these being "bugfix" releases, they are screwing around with supported (major) versions of erlang/elixir and that's not something that's ok for us to do to stable users. Also if you dig into the full release notes, there are some fairly significant things that get snuck in under `- Bug fixes`.

See #132242 for master, where the attempted bump is indeed causing some problems. Help welcome there.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132313
base-commit: 16bf3980bfa0d8929639be93fa8491ebad9d61ec
