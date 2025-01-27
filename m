From: "p-alik" <p-alik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Mon, 27 Jan 2025 07:15:55 +0000
Message-ID: <225743.c2614996826@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2614996826
X-GitHub-Login: p-alik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Of course, here is the link: https://github.com/seqizz/nixos-system-flake/blob/a2f42add7ca46a91449473797d54d798a336539b/nixos/machines/splinter.nix#L79
>
> Thank you. These pinned versions seem to be working for me too on Thinkpad X1 Carbon Gen 11.

Unfortunately the camera doesn't work on my `Dell XPS 9320` with the patch
```
# inxi --machine
Machine:
  Type: Laptop System: Dell product: XPS 9320 v: N/A
    serial: <superuser required>
  Mobo: Dell model: 0CW9KM v: A00 serial: <superuser required> UEFI: Dell
    v: 2.18.1 date: 12/24/2024

# dmesg --level err,warn
[    0.150908]   #1  #3  #5  #7
[    1.113674] pnp 00:05: disabling [mem 0xc0000000-0xcfffffff] because it overlaps 0000:00:02.0 BAR 9 [mem 0x00000000-0xdfffffff 64bit pref]
[    1.179050] hpet_acpi_add: no address or irqs in _CRS
[    1.188512] ENERGY_PERF_BIAS: Set to 'normal', was 'performance'
[    1.300968] wmi_bus wmi_bus-PNP0C14:02: [Firmware Bug]: WQBC data block query control method not found
[   11.332039] booting system configuration /nix/store/amlj455j21jpll709z8jyjff42nmwxkg-nixos-system-ls03064-24.11.713549.035f8c0853c2
[   12.046111] ov01a10: loading out-of-tree module taints kernel.
[   12.276335] resource: resource sanity check: requesting [mem 0x00000000fedc0000-0x00000000fedcffff], which spans more than pnp 00:05 [mem 0xfedc0000-0xfedc7fff]
[   12.276342] caller igen6_probe+0x192/0x8a0 [igen6_edac] mapping multiple BARs
[   22.785796] sof_sdw sof_sdw: ASoC: Parent card not yet available, widget card binding deferred
[   22.798745] sof_sdw sof_sdw: hda_dsp_hdmi_build_controls: no PCM in topology for HDMI converter 3
[   27.760657] ivsc_ace intel_vsc-5db76cf6-0a68-4ed6-9b78-0361635e2447: switch camera to host failed: -110
[   42.944150] block nvme0n1: No UUID available providing old NGUID
[  149.150321] warning: `ThreadPoolForeg' uses wireless extensions which will stop working for Wi-Fi 7 hardware; use nl80211
[ 3209.745720] typec port0-partner: PM: parent port0 should not be sleeping
[49873.361034] typec port0-partner: PM: parent port0 should not be sleeping
[49874.991939] drm card1-DP-7: PM: parent card1 should not be sleeping
[49875.276440] done.

# lspci -k -s 00:05
00:05.0 Multimedia controller: Intel Corporation Alder Lake Imaging Signal Processor (rev 02)
	Subsystem: Dell Device 0af3
	Kernel driver in use: intel-ipu6
	Kernel modules: intel_ipu6
```
