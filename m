From: "chess-seventh" <chess-seventh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 18 Feb 2025 11:03:56 +0000
Message-ID: <225743.c2665308258@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2665308258
X-GitHub-Login: chess-seventh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > And at this time what's the correct (or expected) way of utilizing the IPU6 MIPI camera? The in-nixpkgs module hardware.ipu6 with v4l2-relayd no more works on latest kernel module.
> 
> It turns out that everything is finally working smoothly with the newest patch. Let's thank the great work by [@jwrdegoede](https://github.com/jwrdegoede)!
> 
> ```
>   boot.kernelPackages = pkgs.linuxPackages_latest.extend ( self: super: {
>     ipu6-drivers = super.ipu6-drivers.overrideAttrs (
>         final: previous: rec {
>           src = builtins.fetchGit {
>             url = "https://github.com/intel/ipu6-drivers.git";
>             ref = "master";
>             rev = "b4ba63df5922150ec14ef7f202b3589896e0301a";
>           };
>           patches = [
>             "${src}/patches/0001-v6.10-IPU6-headers-used-by-PSYS.patch"
>           ] ;
>         }
>     );
>   } );
> ```

**Thanks** for all of the efforts put in ! 

I now can actually see the camera listed, but I still have no video output, the mic works fine tho. 
Not sure what I am missing or doing wrong. Any pointer would be greatly appreciated! Thanks again!


Machine: `ThinkPad X1 Carbon Gen 12`

`config.nix`

```
...

    ## Result is the same with any of the 3 platforms.
    hardware.ipu6 = {
      enable = true;
      platform = "ipu6epmtl";
      # platform = "ipu6ep";
      # platform = "ipu6";
    };

...

    boot.kernelPackages = pkgs.linuxPackages_latest.extend ( self: super: {
      ipu6-drivers = super.ipu6-drivers.overrideAttrs (
          final: previous: rec {
            src = builtins.fetchGit {
              url = "https://github.com/intel/ipu6-drivers.git";
              ref = "master";
              rev = "b4ba63df5922150ec14ef7f202b3589896e0301a";
            };
            patches = [
              "${src}/patches/0001-v6.10-IPU6-headers-used-by-PSYS.patch"
            ] ;
          }
      );
    } );

...
```

```
$ nix-info -m

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 24.11 (Vicuna), 24.11.20250126.4e96537`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/store/50yickar04m51aqnc43gxf45g2i0n3k9-source`
 ```

```
$ lsmod | grep -Ei "int3472|ipu"

intel_ipu6_psys       118784  0
intel_ipu6_isys       139264  0
videobuf2_dma_sg       24576  1 intel_ipu6_isys
videobuf2_v4l2         40960  1 intel_ipu6_isys
videobuf2_common       94208  4 videobuf2_v4l2,intel_ipu6_isys,videobuf2_dma_sg,videobuf2_memops
v4l2_fwnode            32768  2 intel_ipu6_isys,ov08x40
v4l2_async             32768  3 v4l2_fwnode,intel_ipu6_isys,ov08x40
intel_ipu6             90112  2 intel_ipu6_isys,intel_ipu6_psys
intel_skl_int3472_tps68470    20480  0
ipu_bridge             24576  2 intel_ipu6,intel_ipu6_isys
videodev              393216  13 v4l2_async,v4l2_fwnode,videobuf2_v4l2,v4l2loopback,intel_ipu6_isys,ov08x40
mc                     90112  6 v4l2_async,videodev,videobuf2_v4l2,intel_ipu6_isys,videobuf2_common,ov08x40
intel_skl_int3472_discrete    28672  0
intel_skl_int3472_common    12288  2 intel_skl_int3472_tps68470,intel_skl_int3472_discrete
led_class              24576  6 snd_hda_codec_generic,videodev,input_leds,iwlmvm,thinkpad_acpi,intel_skl_int3472_discrete
```

```
$ sudo dmesg | grep -Ei "int3472|ipu"

[    0.004969] ACPI: SSDT 0x000000004E125000 0000F9 (v02 LENOVO IpuSsdt  00001000 INTL 20210930)
[   12.646749] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   12.646777] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   12.654904] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   12.663353] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   12.663394] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   12.667080] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   12.667807] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   12.667837] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   12.679329] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   12.684879] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   12.684997] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   12.689234] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   12.692110] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   12.692144] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   12.695498] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   12.698693] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   12.698713] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   12.700474] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   12.701774] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   12.701797] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   12.703863] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   12.721846] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   12.721883] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   12.722619] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   12.723858] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   12.723887] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   12.724475] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   12.764973] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   12.765002] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   12.765580] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   12.780599] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   12.780631] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   12.784187] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   12.803579] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[   12.803695] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   12.804818] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   12.806134] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   12.817251] intel-ipu6 0000:00:05.0: FW version: 20230925
[   12.819776] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   12.822088] intel-ipu6 0000:00:05.0: Found supported sensor OVTI08F4:00
[   12.822130] intel-ipu6 0000:00:05.0: Connected 1 cameras
[   12.823542] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[   12.825324] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   12.826150] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   12.830767] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   12.839923] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   12.840664] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   12.881629] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   12.882308] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[   12.893612] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   12.895882] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   12.911887] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   12.930748] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[   12.930756] intel-ipu6 0000:00:05.0: IPU6-v4[7d19] hardware version 6
[   13.127933] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.129526] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.138547] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.149013] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.150676] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.378241] intel_ipu6_psys.psys intel_ipu6.psys.40: pkg_dir entry count:8
[   13.378316] intel_ipu6_psys.psys intel_ipu6.psys.40: psys probe minor: 0
[   13.478490] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.482139] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.482794] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.493802] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.499189] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.500478] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.502556] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.508576] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.510478] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.712359] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.714445] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.714957] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.757639] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.760108] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.760802] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.767196] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.769376] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.769716] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.772475] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.773701] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.774093] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.778644] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.779934] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.779960] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.781541] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.782249] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.782274] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.785215] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.787546] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.788205] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.791623] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.793598] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.793628] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.800631] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.803302] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.803753] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.811444] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.814605] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.815056] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.817522] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.821196] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.821870] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.824468] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.826607] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.827110] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.829443] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.831109] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.831697] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.834187] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.835967] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.836357] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.838209] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.839864] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.840179] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.842519] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.843911] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.844327] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.847154] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.849654] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.850770] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.853588] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.855931] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.856618] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.859436] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.863266] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.863756] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.865766] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   13.867277] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   13.867700] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   13.869944] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   14.024557] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   14.024580] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   14.025018] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   24.267645] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   24.267700] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   24.269281] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   24.269508] platform INT3472:0b: deferred probe pending: int3472-discrete: Failed to get GPIO
[   24.269518] platform INT3472:0c: deferred probe pending: int3472-discrete: Failed to get GPIO
[  123.733283] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[  123.733348] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[  123.734444] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[  124.196725] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[  124.196796] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[  124.199849] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
```

```
cat dsdt.dsl | grep -A4 '(CAM'
            Device (CAM0)
            {
                Name (_HID, "INT3471")  // _HID: Hardware ID
                Name (_CID, "INT3471")  // _CID: Compatible ID
                Name (_DDN, "IMX135-CRDG2")  // _DDN: DOS Device Name
--
            Device (CAM1)
            {
                Name (_HID, "INT3474")  // _HID: Hardware ID
                Name (_CID, "INT3474")  // _CID: Compatible ID
                Name (_DDN, "OV2740-CRDG2")  // _DDN: DOS Device Name
```
