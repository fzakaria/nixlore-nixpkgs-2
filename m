From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mfcj470dwlpr and mfcj470dw-cupswrapper don't populate cups driver database
Date: Mon, 29 Nov 2021 01:20:16 +0000
Message-ID: <147793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147793
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When adding other drivers like `brgenml1lpr` or `brlaser` the relevant drivers are available in the `cups` database under "brother".  When the same steps are taken to add the `mfcj470*` drivers, they do not appear in the database and cannot be assigned to printers

### Steps To Reproduce
Enable printing and add the drivers like below in `configuration.nix` and `nixos-rebuild`
```nix
services.printing = {
  enable = true;
  drivers = [
    pkgs.brgenml1cupswrapper
    pkgs.brgenml1lpr
    pkgs.mfcj470dwlpr
    pkgs.mfcj470dw-cupswrapper
  ];
};
```
### Expected behavior
Both the `brgenml1` and the `mfcj470` drivers should appear in the `cups` database list.  However, only the `brgenml1` driver appears.  See below screenshot with just that printer.  The few other drivers besides `brgenml1` I've spot checked also seem to appear in the database correctly after a `nixos-rebuild`.

### Screenshots
![image](https://user-images.githubusercontent.com/192939/143794481-fe9c8712-80c9-4cf2-b746-746350ace89b.png)

### Additional context
Noticed that the `mfcj470dwlpr` driver seems to have the same `pname` as the `cupswrapper`.  Fixing this with just `overrideAttrs` didn't seem to make any difference.

https://github.com/NixOS/nixpkgs/blob/3eb5d85beb8f126def8dbf7b35035826bd7dd58f/pkgs/misc/cups/drivers/mfcj470dwlpr/default.nix#L4

### Notify maintainers

@yochai

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.15, NixOS, 21.05.20211031.f0869b1 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre-rc1`
 - channels(root): `"nixos-21.05.3980.f0869b1a2c0, nixos-unstable-21.11pre326932.b165ce0c4ef"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: mfcj470dwlpr mfcj470dw-cupswrapper
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147793
