From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: Fix build on Darwin
Date: Sat, 24 Jul 2021 11:57:38 +0000
Message-ID: <131324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131324
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix the build on Darwin.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Additional information

I built and tested that the binaries ran on Darwin and Linux. I tested debugging in Xcode with a Rust project successfully on Darwin. There are a few caveats:

- The vendored version of lldb contains a broken link to `lldb-argdumper` in `lldb/lib/python3.9/site-packages/lldb`. Possibly related to #125183?
- The vendored version of lldb doesn’t build `debugserver`, but Darwin requires requires a code-signed `debugserver` for debugging to work, so it wouldn’t work even if it did provide it. See #18420.

Not sure what to do about `debugserver`. I worked around the issue by setting `LLDB_DEBUGSERVER_PATH` in `lldb.adapterEnv` to a working `debugserver` from Xcode. I suppose that means the extension is still technically broken out of the box.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131324
base-commit: 2129356a6405cc342e860d87623d3823e8ee3b8c
