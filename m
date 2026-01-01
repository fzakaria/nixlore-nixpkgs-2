From: "sigboe" <sigboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Thu, 01 Jan 2026 21:18:31 +0000
Message-ID: <225743.c3704117883@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3704117883
X-GitHub-Login: sigboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reporting success* on Dell XPS 9320 (without any patches)

 success* green tint, and generally not super quality image,

```nix
hardware.firmware = with pkgs; [
  ipu6-camera-bins
  ivsc-firmware
];  
services.udev.extraRules = ''
  SUBSYSTEM=="intel-ipu6-psys", MODE="0660", GROUP="video"
'';
boot.extraModulePackages = with config.boot.kernelPackages; [ ipu6-drivers ];
```

with libcamera 6 merged into nixpkgs-unstable today, camera finally works. Using "media.webrtc.camera.allow-pipewire" in firefox based browsers, and cheese working also. I just added the above codeblock, removed `hardware.ipu6` module solution.  

Also my user is in the video group, that might also have helped
