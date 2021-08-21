From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/ceph: Add MDS/CephFS test scenario
Date: Sat, 21 Aug 2021 12:10:53 +0000
Message-ID: <135073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135073
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I'm trying to get CephFS working, but as soon as I add an MDS and a Ceph filesystem the health of the cluster goes to WARN, because the MDS restarts all the time.

On top of that I think we need might need to define `mon.N` sections in `ceph.conf` (like so https://github.com/ceph/ceph/blob/3a3fef13d0fbeac87f8658c14c2945411475cdbd/src/sample.ceph.conf#L230-L240) for the MDS to find one.
```
monA # [    6.990658] ceph-mds[871]: 2021-08-21T12:04:48.049+0000 7f3a068cd640 -1 monclient(hunting): handle_auth_bad_method server allowed_methods [2] but i only support [2]
monA # [    6.994386] ceph-mds[871]: failed to fetch mon config (--no-mon-config to skip)
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/135073
base-commit: 899475a8a3cb18ea9f144189daaebd52d0fe501c
