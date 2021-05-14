From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ath11k wireless subsystem times out
Date: Fri, 14 May 2021 19:33:05 +0000
Message-ID: <123025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123025
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Something is broken for me with the wireless system on the current `nixos-unstable-small` branch of nixpkgs (kernel version 5.11.20). My previous version (where it was working) is using kernel version 5.11.14.

The wireless device does not appear in the `ip addr` list.

Relevant logs:

Loading the ath11k drivers:
```
May 14 21:02:52 chaos dhcpcd[1350]: dev: loaded udev
May 14 21:02:52 chaos kernel: ath11k_pci 0000:72:00.0: WARNING: ath11k PCI support is experimental!
May 14 21:02:52 chaos kernel: ath11k_pci 0000:72:00.0: BAR 0: assigned [mem 0xa2500000-0xa25fffff 64bit]
May 14 21:02:52 chaos kernel: ath11k_pci 0000:72:00.0: enabling device (0000 -> 0002)
May 14 21:02:52 chaos kernel: snd_hda_codec_realtek hdaudioC0D0: autoconfig for ALC289: line_outs=1 (0x17/0x0/0x0/0x0/0x0) type:speaker
```
This is where the job times out after waiting 1m30s:
```
May 14 21:02:54 chaos kernel: ucsi_acpi USBC000:00: UCSI_GET_PDOS returned 0 bytes
May 14 21:04:21 chaos systemd[1]: sys-subsystem-net-devices-wlp114s0.device: Job sys-subsystem-net-devices-wlp114s0.device/start timed out.
May 14 21:04:21 chaos systemd[1]: Timed out waiting for device /sys/subsystem/net/devices/wlp114s0.
May 14 21:04:21 chaos systemd[1]: Dependency failed for WPA Supplicant.
May 14 21:04:21 chaos systemd[1]: wpa_supplicant.service: Job wpa_supplicant.service/start failed with result 'dependency'.
May 14 21:04:21 chaos systemd[1]: Dependency failed for Address configuration of wlp114s0.
May 14 21:04:21 chaos systemd[1]: network-addresses-wlp114s0.service: Job network-addresses
```
**To Reproduce**
This occurs when booting using the 5.11.20 kernel on an XPS13 9310. During boot time it says `waiting for a start job` and then fails with
```
Timed out waiting for device /sys/subsystem/net/devices/wlp114s0
```
**Expected behavior**
The system should have a wireless subsystem.

**Additional context**
The `ath11k` driver is experimental and has a history of breaking and then repairing again after a few updates.

**Notify maintainers**

Since this is a kernel module, I am unsure who to tag. I do know @Mic92 has been involved with getting the XPS13 9310 wireless system to work.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123025
