From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardware acceleration not working on chromium based browsers
Date: Sun, 30 Nov 2025 18:26:29 +0000
Message-ID: <249152.c3593035237@nixpkgs.nixlore.dev>
In-Reply-To: <249152@nixpkgs.nixlore.dev>
References: <249152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249152#issuecomment-3593035237
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With these additional arguments, I was able to get hardware acceleration working:
```SH
commandLineArgs = "--use-cmd-decoder=passthrough --enable-features=WaylandLinuxDrmSyncobj,AcceleratedVideoDecodeLinuxZeroCopyGL,AcceleratedVideoDecodeLinuxGL,VaapiOnNvidiaGPUs,AcceleratedVideoEncoder";
```
`chrome://gpu`:

https://github.com/user-attachments/assets/2501e1f1-5342-460d-b9f8-5fbd72e895c0

Unfortunately, Vulkan rendering does not work properly on Wayland desktops.
Just leave it disabled or try adding the proper Vulkan parameters and an additional `--ozone-platform=x11`.
```
NVIDIA GeForce RTX 5090
NVIDIA-SMI 580.105.08
Driver Version: 580.105.08
CUDA Version: 13.0
```
```SH
hardware = {
  bluetooth.enable = true;
  enableAllFirmware = true;
  graphics = {
    enable = true;
    enable32Bit = true;
    # extraPackages = with pkgs; [ ];
    # extraPackages32 = with pkgs; [ ];
  };
  nvidia = {
    package = config.boot.kernelPackages.nvidiaPackages.beta;
    modesetting.enable = true;
    nvidiaSettings = true;
    open = true;
    powerManagement.enable = true;
    powerManagement.finegrained = false;
  };
  nvidia-container-toolkit.enable = true;
};
```
I have already described more information, an overlay, and websites for testing codecs in Issue #299773.
