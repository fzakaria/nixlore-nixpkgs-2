From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Mon, 04 May 2026 21:17:54 +0000
Message-ID: <225743.c4374552618@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-4374552618
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will give some more updates on what's working (and not working) for me on my ov02e10 webcam.

I will echo some comments that things seem to work with pipewire and _not_ v4l2. I am using pipewire, enabling `media.webrtc.camera.allow-pipewire` in firefox, and intentionally not using the ipu6 nixos module. I am not using ipu6-drivers, ipu6-camera-bins, ivsc-firmware, etc.

What's not working: sometimes the camera starts "zoomed in", and seemingly unpredictably "zooms out" back to the normal FOV after a couple seconds. Also, sometimes when the camera has been in use for a while, it will start "strobing" between very underexposed and very overexposed. I don't know why these issues happen so they could just be upstream issues in libcamera and/or the kernel and/or something else.

@plan5:

Chromium has a "PipeWire Camera support" flag in `chrome://flags`, similar to the firefox option. This seems to work for me.

Yes, zoom is bubblewrapped, so it's nontrivial to "libcamerify" it. What I ended up doing is copying zoom-us/package.nix over to my nixos config, and modifying the `extraPreBwrapCmds` to include `export LD_PRELOAD=${libcamera}/libexec/libcamera/v4l2-compat.so`. I'm overriding zoom-us globally via an overlay to use that, so I can still use `programs.zoom-us.enable`.
