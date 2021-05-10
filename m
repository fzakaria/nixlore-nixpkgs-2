From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/davfs2: wrap {,u}mount.davfs with setuid=true
Date: Mon, 10 May 2021 14:05:11 +0000
Message-ID: <122455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122455
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Enabling `davfs2` and setting a `davfs` mount point in `/etc/fstab`:
```
services.davfs2.enable = true;
fileSystems."/home/julm/mnt/example/julm" = {
  device = "https://nextcloud.example.org/remote.php/dav/files/julm/";
  fsType = "davfs";
  options =
    let conf = pkgs.writeText "davfs2.conf" ''
      backup_dir /home/julm/.backup/davfs2/example/julm
      cache_dir /home/julm/.cache/davfs2/example/julm
    ''; in
    [ "conf=${conf}" "user" "noexec" "nosuid" "noauto" ];
};
```
Currently leads to:
```
$ mount ~/mnt/example/julm
/run/current-system/sw/bin/mount.davfs: program is not setuid root
```
This PR makes `mount.davfs` and `umount.davfs` setuid root to make it work.
Note also that https://github.com/NixOS/nixpkgs/commit/fba4c99f4f211f041f66c7e584ed3362aac2555f (mentioned in https://github.com/NixOS/nixpkgs/issues/103683) is required for `umount` to also work.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122455
base-commit: 0aa521e3a00e6954f6b66ad1ace829691efd5164
