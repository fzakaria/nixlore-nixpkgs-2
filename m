From: "0xsimulacra" <0xsimulacra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: no hardware acceleration for nvidia
Date: Sat, 12 Dec 2026 19:06:28 +0000
Message-ID: <401907.c7658005820@nixpkgs.nixlore.dev>
In-Reply-To: <401907@nixpkgs.nixlore.dev>
References: <401907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401907#issuecomment-7658005820
X-GitHub-Login: 0xsimulacra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212190628.pGx5RjdnqyAABlYACOR4-YBx0Z1d3UY0CaslLvy4SfI@z>

For anyone still looking into this, just in case it helps.

As of `nvidia-vaapi-driver 0.0.18`, hardware video encoding isn't supported by the driver, only decoding. See [upstream](https://github.com/elFarto/nvidia-vaapi-driver#codec-support).

Something worth mentioning is that Brave can report `Video Decode: Hardware accelerated` in `brave://gpu` even when hardware decoding isn't actually being used and playback falls back to the CPU, or certain codecs are simply unavailable.

In my case, rendering, compositing, WebGL, etc. were already hardware accelerated, but the **Video Acceleration Information** section was completely empty.

### How to check

- Check whether `brave://gpu` actually lists supported decoding profiles under **Video Acceleration Information**.
- Check whether you can select and watch a 1440p60 stream on Twitch when the streamer offers it as the source quality. Twitch uses HEVC for 1440p.
- Run the following in the browser's developer console to check HEVC decoding capabilities.

```javascript
await navigator.mediaCapabilities.decodingInfo({
    type: "media-source",
    video: {
        contentType: 'video/mp4; codecs="hvc1.1.6.L153.B0"',
        width: 2560,
        height: 1440,
        bitrate: 12000000,
        framerate: 60
    }
})
```

Ideally, you'd get something like this.

```javascript
{
    supported: true,
    smooth: true,
    powerEfficient: true,
    keySystemAccess: null
}
```

To verify that the GPU is actually doing the decoding, run the following while playing a video.

```bash
nvidia-smi dmon -s pucm
```

Check for activity in the `dec` column. In my case, I could confirm that NVDEC was being used.

### What worked for me

My setup:

- NixOS
- Hyprland / Wayland
- NVIDIA RTX 3060
- NVIDIA proprietary driver `620.73.04`
- `nvidia-vaapi-driver 0.0.18`
- Brave Browser `158.1.100.62`

The bare minimum workaround I found on my setup was to launch Brave with the following flag (make sure to completely exit Brave beforehand).

```bash
brave --enable-features=VaapiOnNvidiaGPUs
```

I also tested the following, which worked fine as well.

```bash
brave --enable-features=VaapiOnNvidiaGPUs,AcceleratedVideoDecodeLinuxZeroCopyGL
```

The second feature wasn't necessary to get hardware decoding working, but it can potentially improve performance on Wayland by reducing unnecessary frame copies. I didn't notice any significant difference in CPU usage between the two configurations.

I didn't need `VaapiIgnoreDriverChecks`, `--ignore-gpu-blocklist` or any additional GL/ANGLE flags.

### NixOS configuration

Keep in mind that I already had `nvidia-vaapi-driver` installed.

These are the relevant bits of my system configuration.

```nix
hardware.graphics = {
  enable = true;

  extraPackages = with pkgs; [
    nvidia-vaapi-driver
  ];
};
```

I also have the following environment variables set through my Hyprland Home Manager configuration (leaving out unrelated ones).

```nix
{ profile, lib, ... }:
let
  env = name: value: {
    _args = [
      name
      value
    ];
  };
in
{
  wayland.windowManager.hyprland.settings.env =
    [
      (env "NIXOS_OZONE_WL" "1")
    ]
    ++ lib.optionals (profile == "nvidia") [
      (env "NVD_BACKEND" "direct")
      (env "LIBVA_DRIVER_NAME" "nvidia")
      # (env "__GLX_VENDOR_LIBRARY_NAME" "nvidia")
    ];
}
```

`NVD_BACKEND=direct` is already the default in recent versions of the driver, so explicitly setting it might be redundant.

I also have an Intel iGPU alongside the NVIDIA GPU, in case that's relevant to driver selection. It's a somewhat unusual desktop setup with a 9th-gen mobile Intel Core i9-HK and a desktop RTX 3060. I'm not using NVIDIA PRIME, as I don't need GPU switching or render offloading.

### Home Manager configuration

I wanted to keep the default features provided by the Nixpkgs Brave wrapper and append my own without introducing another `--enable-features` argument that could override the existing one.

This is how I'm doing it for now.

```nix
{ pkgs, lib, ... }:
let
  extraFeatures = [
    "VaapiOnNvidiaGPUs"
    "AcceleratedVideoDecodeLinuxZeroCopyGL" # Optional
    # "VaapiIgnoreDriverChecks"
  ];

  extraFlags = [
    # "--ozone-platform=wayland"
    # "--use-gl=angle"
    # "--use-angle=gl"
  ];

  mkBrave =
    package:
    let
      configured =
        if extraFlags == [ ] then
          package
        else
          package.override (old: {
            commandLineArgs = lib.concatStringsSep " " (
              lib.optional ((old.commandLineArgs or "") != "")
                old.commandLineArgs
              ++ extraFlags
            );
          });
    in
    if extraFeatures == [ ] then
      configured
    else
      configured.overrideAttrs (old: {
        preFixup =
          assert lib.hasInfix "--enable-features=" old.preFixup;
          lib.replaceStrings
            [ "--enable-features=" ]
            [ "--enable-features=${lib.concatStringsSep "," extraFeatures}," ]
            old.preFixup;
      });

  brave = mkBrave pkgs.brave;
  brave-origin = mkBrave pkgs.brave-origin;
in
{
  home.packages = [
    brave
    # brave-origin
  ];
}
```

The `preFixup` override is a bit hacky and depends on the current implementation of the Brave package wrapper, so there's probably a cleaner way to do this.

After enabling `VaapiOnNvidiaGPUs`, the previously empty **Video Acceleration Information** section in `brave://gpu` started listing hardware decoding profiles for H.264, VP8, VP9, HEVC and AV1. I could also watch 1440p60 Twitch streams and confirm NVDEC activity through `nvidia-smi`.

Hopefully this helps someone running into the same issue.

**Side note:**

Possibly related to #299773. I also get the following warning when
launching Brave from the terminal:

> '--ozone-platform=wayland' is not compatible with Vulkan.
> Consider switching to '--ozone-platform=x11' or disabling Vulkan

I have `vulkan-loader` installed in both `hardware.graphics.extraPackages`
and `hardware.graphics.extraPackages32`. However, `brave://gpu` reports
Vulkan as disabled and ANGLE/OpenGL as the active rendering backend.

In my case, hardware video decoding started working with
`VaapiOnNvidiaGPUs` alone, without changing anything related to Vulkan.
I'm not sure whether the two issues are related.
