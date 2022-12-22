From: "RicArch97" <RicArch97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd-boot loader takes very long to start
Date: Thu, 22 Dec 2022 17:15:44 +0000
Message-ID: <207295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207295
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When updating my system about 2 weeks ago, systemd-boot suddenly started up very slow.
I'm not quite sure yet which commit is to blame, but here are the results of `systemd-analyze time`:
```
Startup finished in 11.716s (firmware) + 22.115s (loader) + 7.347s (kernel) + 7.766s (userspace) = 48.945s
graphical.target reached after 7.766s in userspace.
```
22 seconds for loader... I have a powerful system booting from an NVME drive, with a Ryzen 9 5950X CPU and 4000MHz RAM, so these results are quite unexpected.
My thinkpad T470, which is significantly slower, still takes 7 seconds to start loader, but in my experience that's also slower than it used to be.
My bootloader config is simply
```nix
boot.loader = {
  systemd-boot.enable = true;
  systemd-boot.configurationLimit = 5;
  efi.canTouchEfiVariables = true;
};
```

### Steps To Reproduce
Unsure yet. I have done a full wipe of my drive, cleared BIOS CMOS and then reinstalled my system, yet same result.

### Expected behavior
I expect the systemd-boot bootloader to start within like 3 seconds.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.13, NixOS, 23.05 (Stoat), 23.05.20221218.04f574a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/nix/store/v3h6hhxf4f5l5ix3p70jap046zl2plm1-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207295
