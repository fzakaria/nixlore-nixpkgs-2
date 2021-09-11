From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cni-plugin-flannel: init at 20210910
Date: Sat, 11 Sep 2021 17:34:11 +0000
Message-ID: <137412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137412
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

While playing with Kubernetes on NixOS, I noticed that `flannel` plugin is missing from `cni-plugins`, courtesy: containernetworking/plugins#633

So, I packaged this latest snapshot, and able to bootstrap my cluster.

To use it with NixOS: `services.kubernetes.kubelet.cni.packages = with pkgs; [ cni-plugins cni-plugin-flannel ];`

I am happy to assign it to same maintainers as `cni-plugins`, or if `cni-plugins` maintainers want to incorporate in some in existing `cni-plugins` derivation way, that'll be even better.

Thanks!

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/137412
base-commit: f6e9e908ccbcabb365cb5434a4a38dd8c996fc72
