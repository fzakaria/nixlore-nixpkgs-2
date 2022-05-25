From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: canon-cups-ufr2 can't find rastertoufr2
Date: Wed, 25 May 2022 23:11:48 +0000
Message-ID: <174630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174630
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installation of my Canon Color imageCLASS MF644Cdw results in the following error message within the cups interface, as well as a complete inability to print:
```
Idle - "File "/nix/store/lkgpynyyzfgg0r6bwh1l17r60vpgwq15-cups-progs/lib/cups/filter/rastertoufr2" not available: No such file or directory"
```



### Steps To Reproduce
Steps to reproduce the behavior:
1. Have the following in configuration.nix on either unstable or staging-22.05 (the version of canon-cups-ufr2 in 21.05 is _way_ too old to have support for my printer)
```nix
services.printing = {
    enable = true;
    drivers = with pkgs; [
      canon-cups-ufr2
    ];
  };

  # Enable avahi for printer discovery
  services.avahi = {
    enable = true;
    nssmdns = true;
  };
```
2. Attempt to install printer through cups using either autodiscovery or manually specifying the ip address, specifying `canon` for the make and `~Canon MF642C/643C/644C UFR II (en)` for the model
3. Attempt to print something or visit the cups printer status page

### Expected behavior
Cups is able to find the required filter

### Additional context
`rastertoufr2` is indeed not a part of `cups-progs`, from what I was able to figure out, it looks like its supposed to be provided by `canon-cups-ufr2` but the required binary is either not installed properly, the drivers need a patch/workaround to find it on nixos, or both

### Notify maintainers
@dmayle 
### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.7-zen1, NixOS, 22.05 (Quokka), 22.05.20220525.1774dcc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos, nixos-unstable"`
 - channels(nathan): `"nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174630
