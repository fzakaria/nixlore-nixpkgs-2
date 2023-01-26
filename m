From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stage-2-init: error printed if /etc/machine-id is hardcoded in configuration.nix
Date: Thu, 26 Jan 2023 12:52:57 +0000
Message-ID: <212774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212774
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If `environment.etc.machine-id` is used to set the machine id, following error is produced during boot:
```
/nix/store/a5ikk2k4js252mc3pm3lh1kds4d2lb4l-nixos-system-nixos-23.05.20221216.757b822/init: line 130: /etc/machine-id: Read-only file system
```
This doesn't affect the system in any other way, just this error is printed during boot.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `environment.etc.machine-id.text = "b2bc8f4f00362ec4c1dbfb0663d275bd\n";` to configuration.nix
2. `nixos-rebuild boot`
3. reboot and watch the logs

### Expected behavior
No such error is produced.

### Additional context
I'm running NixOS with an ephemeral root on my machine (a la https://grahamc.com/blog/erase-your-darlings). To have the same machine-id across reboots, I've added `environment.etc.machine-id.text = "b2bc8f4f00362ec4c1dbfb0663d275bd\n";` to my `configuration.nix`.

I'm guessing the issue is from this, but I'm not sure what's the best way of fixing it:
https://github.com/NixOS/nixpkgs/blob/396d53eb1efedf16e231ff1282ab88444ccddbb6/nixos/modules/system/boot/stage-2-init.sh#L130

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.12, NixOS, 23.05 (Stoat), 23.05.20221225.fad51ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/wh4nnz2ga9lpxl406ia1cnsi891xaa4x-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212774
