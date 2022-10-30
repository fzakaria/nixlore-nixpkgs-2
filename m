From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire and clight don't play well together anymore: Setting Pixel Format: Device or resource busy
Date: Sun, 30 Oct 2022 23:22:28 +0000
Message-ID: <198732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198732
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I had a working setup of clight and pipewire. My last working generation was October the 8th. The next generation I built, dated October the 13th, does not work anymore. If I stop the pipewire service, clight can access the webcam again.

### Steps To Reproduce
1. start clightd and clight with their respective systemd services
2. run `busctl --expect-reply=false --user call org.clight.clight /org/clight/clight org.clight.clight Capture "bb" false false`

### Expected behavior
The webcam should blink for a second and then clight should update the monitor's backlight based on ambient brightness. This should work together with pipewire.
Instead cligthd logs this:
```
Setting Pixel Format: Device or resource busy
```
and monitor backlight remains unaltered.

### Screenshots

### Additional context

### Notify maintainers

@eadwu
@jtojnar
@Kranzes

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.75, NixOS, 22.05 (Quokka), 22.05.3900.26eb67abc9a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - channels(elia): `"home-manager-22.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198732
