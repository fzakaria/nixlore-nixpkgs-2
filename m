From: "leifhelm" <leifhelm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Argyllcms udev rules do not work
Date: Thu, 17 Nov 2022 10:44:24 +0000
Message-ID: <201612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201612
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I added `argyllcms` to the udev packages and then the system could not build.





### Steps To Reproduce
Nixos configuration:
```nix
{
    services.udev.packages = [ pkgs.argyllcms ];
}
```
### Expected behavior
The system builds.

### Additional context
With
```bash
    sed -i '/udev-acl/d;/usb_id/d;/usb-db/d' usb/55-Argyll.rules
```
in `pkgs/tools/graphics/argyllcms/default.nix` it works.
Error message 1:
```
Checking that all programs called by relative paths in udev rules exist in /nix/store/z5qg6m93yv2wsij772rsljah3ahw1m8b-systemd-251.5/lib/udev... FAIL
usb_id is called in udev rules but not installed by udev
```
Error message 2:
```
Checking that all programs called by relative paths in udev rules exist in /nix/store/z5qg6m93yv2wsij772rsljah3ahw1m8b-systemd-251.5/lib/udev... FAIL
usb-db is called in udev rules but not installed by udev
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.6, NixOS, 22.11 (Raccoon), 22.11.20221104.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201612
