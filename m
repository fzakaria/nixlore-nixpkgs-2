From: "koffydrop" <koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD AMF(AMD Media Framework)
Date: Fri, 28 Mar 2025 23:34:23 +0000
Message-ID: <204502.c2762853733@nixpkgs.nixlore.dev>
In-Reply-To: <204502@nixpkgs.nixlore.dev>
References: <204502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204502#issuecomment-2762853733
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jopejoe1 I messed a bit with trying to get AMF to work, and after adding this to my config, ffmpeg works without issue with all the amf encoders.

```nix
hardware.graphics = {
  enable = true;
  extraPackages = with pkgs; [
    amdvlk
    amf
  ];
  enable32Bit = true;
  extraPackages32 = with pkgs; [
    driversi686Linux.amdvlk
  ];
};
environment.variables.VK_ICD_FILENAMES =
  "/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json:/run/opengl-driver/share/vulkan/icd.d/amd_icd64.json";
```
I ended up with that by referencing [this](https://nixos.org/manual/nixos/unstable/index.html#sec-gpu-accel-vulkan) section of the manual, and importantly, without `environment.variables.VK_ICD_FILENAMES = "/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json:/run/opengl-driver/share/vulkan/icd.d/amd_icd64.json";` I'm not able to get it to work while using the mesa driver.

However neither OBS nor Handbrake were able to detect them (I'm only really interested in OBS but for completeness sake, tested both), and that applies for both the mesa and amdvlk drivers. There isn't (anymore?) a way to use the amdgpu-pro drivers from nixpkgs as far as i could tell.

If you or anyone has some insight into what's going on, or suggestions I could test, it'd be much appreciated!

For a bit more context I'm on nixpkgs-unstable and zen kernel 6.13.7

EDIT:
After this I had issues running a game that worked fine before and after more digging, the VK_ICD_FILENAMES variable wasn't actually doing anything and the system was still using the amdvlk driver. After adding `AMD_VULKAN_ICD = "RADV";` it now prefers mesa, but the encoders don't work with ffmpeg, I am more lost than before now.
