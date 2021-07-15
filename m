From: "stefanDeveloper" <stefanDeveloper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AX200 WiFi not recognized on NixOS
Date: Thu, 15 Jul 2021 14:26:28 +0000
Message-ID: <130280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130280
X-GitHub-Login: stefanDeveloper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Currently I'm trying to set up my Intel WiFi AX200. However, I run into the problem that `iwlwifi` doesn't find it although Intel firmware is provided by the Linux kernel.
```sh
lsmod | grep iwl
iwlmvm                380928  0
mac80211              819200  1 iwlmvm
led_class              20480  4 snd_hda_codec_generic,input_leds,iwlmvm,thinkpad_acpi
iwlwifi               348160  1 iwlmvm
cfg80211              831488  3 iwlmvm,iwlwifi,mac80211
```
`$ lspci | grep AX` doesn't  output anything.

`$ dmesg | grep iwlwifi` doesn't  output anything.
```sh
$ rfkill
ID TYPE      DEVICE                   SOFT      HARD
 0 bluetooth tpacpi_bluetooth_sw unblocked unblocked
 1 wwan      tpacpi_wwan_sw        blocked unblocked
 3 bluetooth hci0                unblocked unblocked

```
I'm not sure if I oversee something in my configuration or if this is general bug. I also checked the other issue #93452, but that didn't help me either.

**To Reproduce**
Steps to reproduce the behavior:

    1. Install AX200 card
    2. rfkill -> check that there is no wireless interface or whatsoever

**Expected behavior**
For wifi to work

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.05.1493.1f4e50f03c5 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.1493.1f4e50f03c5, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:

Additionally, I added my configuration.
```yaml
{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      <nixos-hardware/lenovo/thinkpad/t14/amd/gen1>
      ./hardware-configuration.nix
    ];
  
  nixpkgs.config.allowUnfree = true;
  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelModules = [ "iwlwifi" "iwlmvm "]; 
  boot.extraModprobeConfig = ''
    options bt_coex_active=0 swcrypto=1 11n_disable=8
  '';
  hardware.enableAllFirmware = true;
  hardware.enableRedistributableFirmware = true;
  hardware.firmware = with pkgs; [ 
    wireless-regdb 
  ];

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  networking.networkmanager.enable = true;


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130280
