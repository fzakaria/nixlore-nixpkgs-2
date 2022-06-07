From: "timsears" <timsears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: automatic screen resize no longer works after upgrading to nixos 22.05
Date: Tue, 07 Jun 2022 00:37:38 +0000
Message-ID: <176644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176644
X-GitHub-Login: timsears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The vm no longer automatically resizes when the window containing it changes size.

Running nixos 22.05 in a vm under VMWare Fusion (Player Version 12.2.3 (19436697)) on mac OS Big Sur (11.6.6). Recently upgraded from nixos 21.05.

### Steps To Reproduce
Steps to reproduce the behavior:

0. In your config somewhere is `vmware.guest.enable = true;`
1. Launch nixos vm in VMWare Fusion
2. Use the View menu dropdown to change  from Full Screen to Single Single Window
3. The vm will show black bars on the top and bottom (failed to resize)

### Expected behavior
The desktop background should resize to fill the window, indicating that the window size change was detected by the vm.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Using awesomewm as desktop.

### Notify maintainers
@infinisil @peterhoeg @Artturin .
Sorry for possible spam. I could not identify a clear maintainer for the vmware.guest.enable option.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.20220602.40e2b1a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-21.05.4726.530a53dcbc9"`
 - nixpkgs: `/nix/store/vmsmfym5036s433m4k2n72wkj198k6za-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176644
