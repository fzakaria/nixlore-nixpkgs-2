From: "winny-" <winny-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request - services.zfs.autoSnapshot.enable: warn if no datasets are set up
Date: Mon, 06 Jun 2022 21:51:57 +0000
Message-ID: <176636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176636
X-GitHub-Login: winny-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
While `services.zfs.autoSnapshot.enable` is set to `true`, there is no feedback if the configuration does not have any effect - such as the case if the user did not set `com.sun:auto-snapshot=true` on any of the datasets.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Create a ZFS based install
2. Forget to set `com.sun:auto-snapshot=true` on any of the datasets
3. Add `services.zfs.autoSnapshot.enable=true;` to your `configuration.nix`

### Expected behavior
`nixos-rebuild switch` should complain about a configuration that does not make sense.  Probably not be an error, perhaps warn the user they need to take additional action to enable the feature.

### Additional context

Documentation and notes about using this feature:

- https://search.nixos.org/options?channel=22.05&show=services.zfs.autoSnapshot.enable&from=0&size=50&sort=relevance&type=packages&query=autosnapshot.enable
- https://nixos.wiki/wiki/ZFS#How_to_use_the_auto-snapshotting_service

### Notify maintainers

Checked git blame, at-ing the two authors that touched `zfs.nix` recently:

- @ElvishJerricco
- @grahamc

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
winston@stargate ~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.379.08950a6e29c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05.379.08950a6e29c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176636
