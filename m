From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kata-containers: init at 1.11.2
Date: Mon, 20 Jul 2020 12:42:35 +0000
Message-ID: <93526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93526
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Package `kata-containers` for nixpkgs.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Testing
```
nix-build -A kata-containers.runtime-qemu
bundle="/tmp/bundle"
rootfs="$bundle/rootfs"
sudo docker export $(sudo docker create busybox) | tar -C "$rootfs" -xvf -
mkdir -p "$rootfs" && (cd "$bundle" && <nixpkgs>/result/bin/kata-runtime spec)
sudo result/bin/kata-runtime --log=/dev/stdout run --bundle="$bundle" --console= --pid-file=/tmp/pid foo
```
CC @adisbladis @zowoq @saschagrunert @vdemeester

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93526
base-commit: e303532eabc81d52ea79bc04f2e463bf931451b4
