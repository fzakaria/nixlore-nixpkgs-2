From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No SoapySDR input in SDRangel
Date: Fri, 08 Sep 2023 14:51:00 +0000
Message-ID: <254052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254052
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The SoapySDR input is missing in SDRangel

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install and run SDRangel

### Expected behavior
SoapySDR should be available in SDRangel.

### Additional information

```
  nixpkgs.overlays = [
    inputs.nur.overlay
    (final: prev: {
      soapysdr-with-plugins = prev.soapysdr.override { extraPackages = [ prev.soapysdrplay ]; };
    })
  ];
```

### Notify maintainers

@alkeryn @Tungsten842 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.1, NixOS, 23.11 (Tapir), 23.11.20230906.0bffda1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - channels(suhr): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254052
