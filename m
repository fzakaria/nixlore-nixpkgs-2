From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [nixos/stunnel]: Add globalConfig and switch to freeform for servers/clients
Date: Wed, 21 Jul 2021 17:28:10 +0000
Message-ID: <130964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130964
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The current stunnel module offers very limited configurability. For example, it does not let the user choose PSK ciphers.

###### Things done

The pull request adds a new option `services.stunnel.globalConfig`, which is the driver for configurations set in https://www.stunnel.org/static/stunnel.html#GLOBAL-OPTIONS
Existing options will generate default values inside `globalConfig`.

At the same time, the submodules for `services.stunnel.servers` and `services.stunnel.clients` (https://www.stunnel.org/static/stunnel.html#SERVICE-LEVEL-OPTIONS) were turned into freeform modules with liberal attribute types. This let's a user model an arbitrary config with just nix.

All of this is done in a backwards compatible way, where the options whose names don't directly match with stunnel options (verifyHostName, certMode, enableInsecureSSLv3) are still available.

Some server/client (cert/verifyPeer/verifyChain) options were removed together with an assertion, because their presence only made sense in a non-PSK setting. Because the submodules are now freeformStyle, they will still work however.

Also added a test alongside.

Updated 2021-07-21:

- Also changed the default log level from `info` to `notice` to reduce logging noise in frequent environments by default. If a user wants to debug connections, they know where the knob is.
- Removed previous maintainers as per request, taking over the module.

Updated 2021-07-22:

- Correctly generate list of strings

Updated 2021-07-24

- Fixed a bug with lists in globalConfig and restructured config generation
- Removed some dead code

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Current maintainers: @lschuermann @dasJ

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130964
base-commit: 45980bc62c38b85eae194b6766a9bd080e0d3a24
