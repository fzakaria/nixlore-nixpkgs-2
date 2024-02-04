From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sun, 04 Feb 2024 19:33:33 +0000
Message-ID: <225743.c1925891310@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1925891310
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like we're finally getting an open source stack. 

From https://hansdegoede.livejournal.com/27909.html:

- Description of the stack
  - [x] Kernel driver for the camera sensor, for the ov2740 used on current Lenovo designs (excluding MTL) I have landed all necessary kernel changes for this upstream.
    - *Looks like these patches landed in v6.7-rc5*
  - [ ] Kernel support for the CSI receiver part of the IPU6 Intel is working on upstreaming this and has recently posted [v3 of their patch series](https://lore.kernel.org/linux-media/20240111065531.2418836-1-bingbu.cao@intel.com/) for this upstream and this is under active review.
  - [ ] A FOSS Software ISP stack inside libcamera to replace the missing IPU6 ISP (processing-system/psys) support. Work on this is under way. I've recently send out [v2 of the patch-series for this](https://lists.libcamera.org/pipermail/libcamera-devel/2024-January/040113.html).
  - [x] Firefox pipewire camera support and support for the camera portal to get permission to access the camera. My colleague Jan Grulich has been working on this, see [Jan's blogpost](https://jgrulich.cz/2023/11/24/pipewire-camera-support-in-firefox-2/). Jan's work has landed in the just released Firefox 122.


Also, the firmware recently landed in linux-firmware: https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/?id=1b24d7d3379b5dde99fcb17e796cdd5fe0a668bd
