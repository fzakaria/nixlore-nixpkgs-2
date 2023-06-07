From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: input-remapper service does not start
Date: Wed, 07 Jun 2023 11:43:16 +0000
Message-ID: <236441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236441
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I cannot use the `input-remapper` package. The service doesn't start. The error message is `ERROR: Is the service already running? (g-dbus-error-quark: GDBus.Error:org.freedesktop.DBus.Error.AccessDenied: Connection ":1.83" is not allowed to own the service "inputremapper.Control" due to security policies in the configuration file (9))`

### Steps To Reproduce
Steps to reproduce the behavior:
```bash
sudo nix-env -iA nixos.input-remapper
sudo systemctl enable-then-start input-remapper.service # even after reboot
```
### Expected behavior

Service starts. `input-mapper-gtk` can be launched afterwards.

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/1188465/9da4970d-80fa-4acc-81c7-d7acba3ef03f)

### Additional context

I feel like this is a problem with polkit/systdem/dbus but I have no clue about these frameworks.

I realize that the following lines might be missing. I added them to `preFixup` for testing purposes (i.e. during `postInstall`, the files are not yet in `$out/...`)
```bash
    sed -r "s#/usr/bin/input-remapper-control#$out/bin/input-remapper-control#g" -i $out/share/polkit-1/actions/input-remapper.policy
    sed -r "s#/usr/bin/input-remapper-control#$out/bin/input-remapper-control#g" -i $out/usr/share/input-remapper/input-remapper.policy
```
I used them like so but the newly installed service was still not working for me:
```nix
# Install with nix-env -if <file.nix>
{ pkgs ? import <nixpkgs> {} }:

pkgs.input-remapper.overrideAttrs (oldAttrs: {
  preFixup = oldAttrs.preFixup + ''
    sed -r "s#/usr/bin/input-remapper-control#$out/bin/input-remapper-control#g" -i $out/share/polkit-1/actions/input-remapper.policy
    sed -r "s#/usr/bin/input-remapper-control#$out/bin/input-remapper-control#g" -i $out/usr/share/input-remapper/input-remapper.policy
  '';
})



```
### Notify maintainers

@LunNova @SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.112, NixOS, 22.11 (Raccoon), 22.11.4369.99fe1b87052`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - channels(rolf): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236441
