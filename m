From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: octoprint-pisupport: Cannot run `vcgencmd` to get throttle status
Date: Sat, 14 Jan 2023 04:21:28 +0000
Message-ID: <210629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210629
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

[`octoprint-pisupport`](https://github.com/NixOS/nixpkgs/blob/89e49d8/pkgs/applications/misc/octoprint/default.nix#L53-L71) is a bundled OctoPrint plugin that fetches diagnostic information when running on a Raspberry Pi.

The plugin tries to run `vcgencmd`, a utility included in `libraspberrypi`. The default path in the plugin is `/usr/bin/vcgencmd`, which does not exist on NixOS, so the command fails.

Fixing that is easy enough, either by patching `octoprint-pisupport` or by setting the `vcgencmd_throttle_check_command` plugin config key. However, the command still fails:
```
octoprint.plugins.pi_support - WARNING - Cannot parse "/nix/store/6rc4gk09hd1cq3h4l8xll3nyzwl7sm7i-libraspberrypi-unstable-2022-03-23/bin/vcgencmd get_throttled" output: VCHI initialization failed
```
OctoPrint then recommends that you add the `octoprint` user to the `video` group, but that doesn't fix the problem. The issue is that `vcgencmd` is trying to access `/dev/vchiq`, the interface to the video controller on the Pi. On Raspberry Pi OS, `/dev/vchiq` is owned by `root:video` with `660` permissions. On NixOS, it's `root:root` with 600.

I tried setting `DeviceAllow=/dev/vchiq rw` in `octoprint.service`, but that didn't work either. I am not sure why, or how to diagnose that issue further.

### Steps To Reproduce

1. Configure `services.octoprint.enable = true` on a Raspberry Pi running NixOS
2. `journalctl -u octoprint.service | grep pi_support`

### Expected behavior

The plugin should find `vcgencmd` and successfully run it with no additional configuration required by the user.

### Notify maintainers

@abbradar @gebner @WhittlesJr @gador

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.11 (Raccoon), 22.11.20221224.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210629
