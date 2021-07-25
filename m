From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] 1password: 1.9.1 -> 1.11.2
Date: Sun, 25 Jul 2021 16:46:34 +0000
Message-ID: <131497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131497
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(This is my first `nixpkgs` PR, so feel free to correct any errors I make in drafting this PR.)

This PR updates `1password` from version 1.9.1 to version 1.11.2. As you can see in the [release notes](https://app-updates.agilebits.com/product_history/CLI), since version 1.11.1 1password has been distributing a binary for `apple_universal` instead of `darwin_amd64` to support M1 Macs. If that is a problem, we can revert this to version 1.11.0, which is the last version that has `darwin_amd64`. I don't have a Mac machine handy to test this on MacOS, unfortunately.

I fetched the SHAs with
```
nix-prefetch-url --unpack https://cache.agilebits.com/dist/1P/op/pkg/v1.11.2/op_linux_386_v1.11.2.zip
nix-prefetch-url --unpack https://cache.agilebits.com/dist/1P/op/pkg/v1.11.2/op_linux_amd64_v1.11.2.zip
nix-prefetch-url --unpack https://cache.agilebits.com/dist/1P/op/pkg/v1.11.2/op_linux_arm_v1.11.2.zip
nix-prefetch-url --unpack https://cache.agilebits.com/dist/1P/op/pkg/v1.11.2/op_apple_universal_v1.11.2.pkg
```
and got
```
path is '/nix/store/wifdcgnjn9p5ljh3vlgdfbfm2vsg3r9j-op_linux_386_v1.11.2.zip'
0rh5bakj9qd43cf6wj5v46a3h98kcwqyc0f1yw72wvcacvjycyjz
path is '/nix/store/28z2c9zw03pfq7cadwcfm3fhj3rq3956-op_linux_amd64_v1.11.2.zip'
00nf0cb8cxk1pvzr1wq778wvikzrlzy38r3rzkq44whdpdj50jzx
path is '/nix/store/fpklzjc39wiw24jc1h2q2jyvsyk1zr03-op_linux_arm_v1.11.2.zip'
1gv282z49bj3ln5na4wb1z5455a64cyd54fp5i96k8shaxd0apxf
path is '/nix/store/qydgwga60z8w3p37ml2csh92505ic76y-op_apple_universal_v1.11.2.pkg'
14j9071ckd7dy7b8687231rbgyxb96iwwdlpxwyngcq57vhl7n7j
```
###### Motivation for this change

Upgrade the 1password CLI to the latest version (I needed some new features for my dotfiles).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  ```
  david@nixos:~/git/nixpkgs/ > ./result/bin/op --version
  1.11.2
  ```
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131497
base-commit: e731250332709eed4384c1176cc176eb217fc55f
