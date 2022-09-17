From: "tobiashort" <tobiashort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plymouth not showing on reboot or shutdown
Date: Sat, 17 Sep 2022 07:48:26 +0000
Message-ID: <191620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191620
X-GitHub-Login: tobiashort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The following I am experiencing on the current stable version (22.05) and unstable version (22.11). When having plymouth activated like seen in the code snippet below, the splash screen does not show or does only show some milliseconds when rebooting or shutting down. Instead some messages are displayed, that look like error messages to me.

```console
  # Boot splash
  boot.plymouth.enable = true;
  boot.plymouth.theme = "breeze";
  boot.initrd.systemd.enable = true;
```

```console
[    87.778393] sd-umoun[2335]: Failed to unmount /oldroot/nix/store: Device or resource busy
[    87.778853] sd-umoun[2336]: Failed to unmount /oldroot/dev: Device or resource busy
[    87.779264] sd-umoun[2337]: Failed to unmount /oldroot: Device or resource busy
[    87.779715] shutdown[1]: Could not detach DM /dev/dm-0: Device or resource busy
[    87.780182] shutdown[1]: Failed to finalize file systems, DM devices, ignoring.
```

Those messages I cannot find in any journal or log file. I had to record it by video.

I did some researches and I could find some posts with similar issues in other distributions. It may has something to do with full disk encryption via luks which is also enabled on my machine. In some cases it might have something to do with Nvidia, but in my case I have only an integrated Intel GPU. So I could not find a  solution.

The messages may be not that harmful and I could live with ignoring them, but I still want to see my splash screen on shutdown or reboot, which is not the case.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable boot splash as described above
2. Shutdown or reboot the system

### Expected behavior
The splash screen is showing when rebooting or shutting down, instead of those messages.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.67, NixOS, 22.11 (Raccoon), 22.11pre408827.1158501e7c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

I did switch to unstable to test this behaviour there

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191620
