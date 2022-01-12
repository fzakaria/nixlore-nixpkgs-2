From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support pluggable ethernet devices (avoid "Timed out while waiting for device")
Date: Wed, 12 Jan 2022 10:10:55 +0000
Message-ID: <154737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154737
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have configured a pluggable ethernet device (from a dock) on my NixOS system with `networking.interfaces.enp0s13f0u1u4.useDHCP = true`. When I boot without the dock plugged in, it now waits 1m30s for the ethernet device to appear (which won't happen) and then proceed booting normally.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure a pluggable or non-existing ethernet device
2. Boot without the device
3. Systemd will show a message: `Waiting for a start job for device ...`
4. After 1m30s, systemd will time out logging `Timed out waiting for device /sys/subsystem/net/devices/enp0s13f0u1u4`
5. The boot completes succesfully

### Expected behavior

If the pluggable ethernet device is not present when booting, systemd should not needlessly delay the booting process by waiting on the device to appear.

This should probably not be the default behavior however, since some systems depend on an ethernet connection to be present. We probably want an option to set `networking.interfaces.<name>.pluggable = true;` to enable skipping the device at boot time.

### Additional context
I am using a Dell XPS 13 with a dock.

### Notify maintainers

@symphorien, @Artturin, @rnhmjoj

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.10, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(rien): `""`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154737
