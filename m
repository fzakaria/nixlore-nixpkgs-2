From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/vmware-guest: fix headless option
Date: Wed, 20 Oct 2021 19:46:52 +0000
Message-ID: <142408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142408
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The headless option broke with 7d8b303e3fd76ccf58cfe26348e889def3663546
because the path `/bin/vmware-user-suid-wrapper` does not exist in the
headless variant of the open-vm-tools package.

Since the vmblock fuse mount and vmware-user-suid-wrapper seem to only
be used for shared folders and drag and drop, they should not exist in
the vmware-guest module if it is configured as headless.

###### Motivation for this change

Without this change building a machine with a NixOS config including
```
virtualisation.vmware.guest = {
  enable = true;
  headless = true;
};
```
leads to an error like:
```
error: builder for '/nix/store/i4kx9b1yf38l8bsqm5z6p2s8xng881d0-ensure-all-wrappers-paths-exist.drv' failed with exit code 1;
       last 4 log lines:
       > Checking that Nix store paths of all wrapped programs exist... FAIL
       > The path /nix/store/sszc7nzqh3xkpahcl4r4j3i3067863rg-open-vm-tools-11.3.5/bin/vmware-user-suid-wrapper does not exist!
       > Please, check the value of `security.wrappers."vmware-user-suid-wrapper".source`.
       > 
       For full logs, run 'nix log /nix/store/i4kx9b1yf38l8bsqm5z6p2s8xng881d0-ensure-all-wrappers-paths-exist.drv'.
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142408
base-commit: 18b39d6b57c2778af0eaff2d970911a46b188303
