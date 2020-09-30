From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GDM start failed, possibly related to wpa_supplicant
Date: Wed, 30 Sep 2020 16:56:54 +0000
Message-ID: <99184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99184
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Thinkpad X1 YOGA 2020, sometimes, GDB failed to startup and the screen stuck at the terminal login prompt.

**To Reproduce**
Reboot the machine with command `reboot` (this is not important, sometime cold start can also cause this failure.

**Expected behavior**
The system boot up normall and show GDM login screen

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
By checking the `journal -b` output, I find that in the boot process that failed, shortly before the step in which GDM should start, an error
```
Oct 01 00:40:27 perseus NetworkManager[1023]: <error> [1601484027.8532] device (wlp0s20f3): Couldn't initialize supplicant interface: Failed to D-Bus activate wpa_supplicant service
...
...
...
Oct 01 00:40:36 perseus systemd-logind[999]: Failed to start session scope session-c1.scope: Connection timed out

```
While in conditions that GDB started normally, there is no above error.

My wifi card is :
```
00:14.3 Network controller [0280]: Intel Corporation Wireless-AC 9462 [8086:02f0]
```
By changing the backend of networkmanager to iwd does not solve this problem, but the error is slightly different. Could it be related to the wifi driver?

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.11, NixOS, 20.09beta538.0cfe5377e89 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09"`
 - channels(astrojhgu): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99184
