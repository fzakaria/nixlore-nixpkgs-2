From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi4: GPIO Access and Hardware Revision Missing
Date: Fri, 14 May 2021 14:03:47 +0000
Message-ID: <122993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122993
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Accessing the GPIO functionality on a Raspberry Pi4 is hindered by some special behaviour, that seems to be NixOS specific: `/proc/cpuinfo` is missing the hardware revision, and some memory protection mechanisms prevent controlling GPIO pins. Therefore, both the [piogpio C library](https://github.com/joan2937/pigpio) and the [RPi.GPIO python library](https://pypi.org/project/RPi.GPIO/) do not work on NixOS. While `libgpiod` from nixpkgs works fine, it lacks lots of functionality (I2C, PWM, event callbacks, ...).
Working around the hardware revision checks by patching the pigpio C code, one then hits some memory protection settings, resulting in a permission denied error.

**To Reproduce**
Steps to reproduce the behavior:
1. Build the current pigpio v79 [pigpio.nix](https://github.com/NixOS/nixpkgs/files/6479156/default.nix.txt) (without the patch)
2. Execute `nix-shell -p pigpio --run "pigpiod"` on Raspberry Pi4 as root -> 
```
2021-05-14 15:48:59 initCheckPermitted: 
+---------------------------------------------------------+
|Sorry, this system does not appear to be a raspberry pi. |
|aborting.                                                |
+---------------------------------------------------------+
```
3. Patch pigpio to ignore the hardware revision checks ([Pi4Revision.patch.txt](https://github.com/NixOS/nixpkgs/files/6479181/Pi4Revision.patch.txt)), Execute `nix-shell -p pigpio --run "pigpiod"` on Raspberry Pi4 as root -> `initPeripherals: mmap gpio failed (Operation not permitted)`
4. Build RPi.GPIO for Python [rpigpio.nix.txt](https://github.com/NixOS/nixpkgs/files/6479256/rpigpio.nix.txt), in a root `nix-shell` with this python lib the Raspberry wont be recognised as Raspberry Pi4 at all and the library will raise an error on import.


**Expected behavior**
`/proc/cpuinfo` should contain the `Revision` field to be compatible with other operating systems and common Raspberry Pi libs.
GPIO memory should be accessible.


**Additional context**
- [Original bug report against pigpio](https://github.com/joan2937/pigpio/issues/464)
- [Memory access issues on 64 bit linux, solved with correct kernel parameters](https://github.com/joan2937/pigpio/issues/259)
- [Related to similar problems on Raspberry Pi3 on NixOS](https://github.com/NixOS/nixpkgs/issues/100620)

**Notify maintainers**
@thoughtpolice 

**Metadata**
```
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.17, NixOS, 21.05pre289039.d1601a40c48 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre289039.d1601a40c48"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/122993
