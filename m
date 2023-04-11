From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 11 Apr 2023 13:31:40 +0000
Message-ID: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently a couple of PRs introduced support for Intel MIPI/IPU6 based webcams. (#212799, #225160, #225292)

As the upstream situation for these devices currently is a mess, this does not work on all devices.

This tracking issue should serve two purposes:
- success-reports which help us collect a list of known-good configurations
- failure-reports which help us improve the nixos-module 

# reporting success

please provide the following information:
- device (eg. `Lenovo X1 Carbon Gen 10 21CB00B9GE`)
- `uname -a`
- `nixos-version`

# reporting failure

please provide the following information:
- device (eg. `Lenovo X1 Carbon Gen 10 21CB00B9GE`)
- `uname -a`
- `nixos-version`
- `lsmod | grep -Ei "int3472|ipu"`
- `dmesg | grep -Ei "int3472|ipu"`
- ```
    nix shell nixpkgs#acpica-tools
    sudo cat /sys/firmware/acpi/tables/DSDT > dsdt.dat
    iasl -tc dsdt.dat
    grep -A4 '(CAM' dsdt.dsl # output of this please
    ```


# Known-good devices
- Lenovo X1 Carbon Gen 10 (21CB00B9GE)
  -  1x FHD RGB+IR Camera with ThinkShutter
- Lenovo X1 Yoga Gen 7 (21CD0073GE)
  - 1x 1080P FHD IR+RGB with ThinkShutter and Dual Array Microphone

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225743
