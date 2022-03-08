From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NVIDIA v495.x driver spamming dbus-messages
Date: Tue, 08 Mar 2022 09:50:48 +0000
Message-ID: <163294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163294
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The nvidia driver is spamming this message over and over again when an OpenGL or Vulkan application is running (e.g. GNOME).

```
error time=1646729515.683120 sender=org.freedesktop.DBus -> destination=:1.57 error_name=org.freedesktop.DBus.Error.ServiceUnknown reply_serial=2650
   string "The name nvidia.powerd.server was not provided by any .service files"
method call time=1646729515.719864 sender=:1.57 -> destination=nvidia.powerd.server serial=2651 path=/nvidia/powerd/datapacket; interface=nvidia.powerd.datapacket; member=AutoflDatapacket
   struct {
      int32 4209
      int32 804341
      int64 293738006064
      double 1.93322e+19
      double 2.45137e+28
      double 1.66595e+31
      double 4.63853e-310
      int32 21859
      int32 21860
   }
```

After some time, the journal is also spammed with this error:

```
dbus-daemon[1023]: [system] Rejected: destination has a full message queue, 0 matched rules; type="error", sender="(unset)" ((bus)) interface="(unset)" member="(unset)" error name="org.freedesktop.DBus.Error.ServiceUnknown" requested_reply="1" destination=":1.470" (uid=1000 pid=220506 comm="/run/current-system/sw/bin/gala " label="kernel")
```

Making the system unstable. My Pantheon session crashed.

It is a known issue: https://forums.developer.nvidia.com/t/bug-nvidia-v495-29-05-driver-spamming-dbus-enabled-applications-with-invalid-messages/192892

It should be fixed with 510.xx (beta) driver:

>Fixed a bug which caused OpenGL and Vulkan applications to generate excessive traffic over dbus while attempting to communicate with nvidia-powerd, even though nvidia-powerd was not running.

https://www.nvidia.com/Download/driverResults.aspx/184911/en-us

Our beta version is behind stable, so i can't test the fix.

https://github.com/NixOS/nixpkgs/blob/4f0c8d0512503ff15a0894cf81eb68c536b78aac/pkgs/os-specific/linux/nvidia-x11/default.nix#L29-L34

### Steps To Reproduce
Steps to reproduce the behavior:
1. use nvidia GPU and driver
2. start OpenGL application
3. `sudo dbus-monitor --system`

### Expected behavior
Stable system, no errors or crashes

### Additional context
nvidia sucks, use amd instead

### Notify maintainers
The nvidia driver has no maintainer :grimacing:

https://github.com/NixOS/nixpkgs/blob/4f0c8d0512503ff15a0894cf81eb68c536b78aac/pkgs/os-specific/linux/nvidia-x11/generic.nix#L117

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.11, nixos-21.11.335443.e84444b14cc, nixos-hardware, nixos-unstable-22.05pre347947.689b76bcf36"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163294
