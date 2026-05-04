From: "plan5" <plan5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Mon, 04 May 2026 08:14:52 +0000
Message-ID: <225743.c4369300600@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-4369300600
X-GitHub-Login: plan5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Partial success** 

I will update this as I progress.

Model:
Dell Inc. Latitude 7450

uname -a:
Linux dell-laptop 7.0.2 #1-NixOS SMP PREEMPT_DYNAMIC Mon Apr 27 13:30:19 UTC 2026 x86_64 Toybox

nixos-version:
25.11.10031.755f5aa91337 (Xantusia)

Partial success without using `hardware.ipu6` and with 
```
boot.kernelPackages = pkgs.linuxPackages_latest; # Not sure if this is necessary. I will try without and remove it (or this comment) when I'm done.

services.pipewire = {
    enable = true;
    pulse.enable = true;
    wireplumber.enable = true;
};
environment.systemPackages = with pkgs; [
    libcamera
    libcamera-qcam #optional, for testing
];
```

Additionaly, I've created `$HOME/.config/wireplumber/wireplumber.conf.d/99-libcamera.conf` containing the following.
This may not be necessary if you don't have `v4l2` installed, which is needed for the OBS Studio Virtual camera in my case.
```
wireplumber.profiles = {
   main = {
      monitor.v4l2 = disabled
      monitor.libcamera = optional
   }
}
```


**Working context**

I first verified that it works using `qcam` from the libcamera-qcam package.

Then I verified it works on Firefox / LibreWolf with the following setting in `about:config`
```
media.webrtc.camera.allow-pipewire = true
```
You can use the [Mozilla gUM Test page](https://mozilla.github.io/webrtc-landing/gum_test.html) in any Browser for a quick test.

**Still broken context** (suggestions welcome!)

obs-studio: There is a Pipewire Camera Source and it lets me select something like "internal front camera" but the image remains black. Tried running with `libcamerafy` to no avail.

chromium: Haven't tried changing any settings.

zoom: Installed via `programs.zoom-us.enable = true;` . This is likely more involved to fix because zoom seems to be running inside bubblewrap.
