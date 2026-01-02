From: "kshen000" <kshen000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 02 Jan 2026 06:17:33 +0000
Message-ID: <225743.c3704567878@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3704567878
X-GitHub-Login: kshen000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> # Reporting success* on Dell XPS 9320 (without any patches)
> success* green tint, and generally not super quality image,
> 
> hardware.firmware = with pkgs; [
>   ipu6-camera-bins
>   ivsc-firmware
> ];  
> services.udev.extraRules = ''
>   SUBSYSTEM=="intel-ipu6-psys", MODE="0660", GROUP="video"
> '';
> boot.extraModulePackages = with config.boot.kernelPackages; [ ipu6-drivers ];
> with libcamera 6 merged into nixpkgs-unstable today, camera finally works. Using "media.webrtc.camera.allow-pipewire" in firefox based browsers, and cheese working also. I just added the above codeblock, removed `hardware.ipu6` module solution.
> 
> Also my user is in the video group, that might also have helped

The image is still green tinted and grainy? I was hoping that we could have a clear image from the camera.

Which kernel version is in unstable channel now? 6.19? With 6.18.2 kernel, I had to do the kernel patch and chrome flag with pipewire enabled. libcamera 6 was not needed.
