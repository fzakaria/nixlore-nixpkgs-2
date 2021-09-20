From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/syncoid: Delegate permissions to parent dataset if target is missing
Date: Mon, 20 Sep 2021 19:38:29 +0000
Message-ID: <138742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138742
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to address a regression introduced in #131118. That was brought up in https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-907790819

When syncing the first dataset, syncoid expects that the target dataset doesn't exist to have a clean slate to work with. So during
runtime we'll check if the target dataset does exist and if it doesn't - delegate the permissions to the parent dataset instead.

But then, on unallow, we do the unallow on both the target and the parent since the target dataset should have been created at this point, so the unallow can't know which dataset that got permissions just by which datasets exists.

These are parts of my unit files now:
```
ExecStartPre=-+/nix/store/0sy0xcwjv4i1j211fjjjnkig6d61inir-zfs-allow-zroot-home
ExecStopPost=-+/nix/store/c2xpiff3pz7xhnhlzvs3s6fs5fnxn7sk-zfs-unallow-zroot-home
```
Contents of these files:
```bash
### Content of /nix/store/0sy0xcwjv4i1j211fjjjnkig6d61inir-zfs-allow-zroot-home
#!/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/bash
# Here we explicitly use the booted system to guarantee the stable API needed by ZFS

# Run a ZFS list on the dataset to check if it exists
if '/run/booted-system/sw/bin/zfs' 'list' 'zroot/home'; then
  '/run/booted-system/sw/bin/zfs' 'allow' 'syncoid' 'bookmark,hold,send,snapshot,destroy' 'zroot/home'
else
  '/run/booted-system/sw/bin/zfs' 'allow' 'syncoid' 'bookmark,hold,send,snapshot,destroy' 'zroot'
fi


### Content of /nix/store/c2xpiff3pz7xhnhlzvs3s6fs5fnxn7sk-zfs-unallow-zroot-home
#!/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/bash
# Here we explicitly use the booted system to guarantee the stable API needed by ZFS
'/run/booted-system/sw/bin/zfs' 'unallow' 'syncoid' 'bookmark,hold,send,snapshot,destroy' 'zroot/home'
'/run/booted-system/sw/bin/zfs' 'unallow' 'syncoid' 'bookmark,hold,send,snapshot,destroy' 'zroot'
```
###### Motivation for this change

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138742
base-commit: e9bd47e681ae711b522674953e2e17d657adfc99
