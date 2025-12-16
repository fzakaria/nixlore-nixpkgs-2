From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 16 Dec 2025 19:06:48 +0000
Message-ID: <225743.c3661983732@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3661983732
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you show me which cameras show up for you in firefox/chromium, and if there's multiple, which one you're selecting? Based on those log messages, it looks like you're using the V4L2 camera interface (shows up in Firefox as `ipu6` or `Intel MIPI Camera`), which might still be borked. But I'm using the libcamera device directly (shows up as `ov02e10` for me, requires `media.webrtc.camera.allow-pipewire=true` in your about:config) and that seems to be working now.

`ov02e10` Doesn't show up on my system.
I get `Intel MIPI Camera` when I enable everything but that just shows a black picture.

How do you use libcamera directly?
I feel like I'm missing something essential here.

```
~ ❯ cam -l
[0:29:16.891445746] [37729]  INFO IPAManager ipa_manager.cpp:147 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
[0:29:16.891633570] [37729]  INFO Camera camera_manager.cpp:340 libcamera v0.6.0
[0:29:16.902384218] [37732]  INFO SimplePipeline simple.cpp:1779 No sensor found for /dev/media1
[0:29:16.902651069] [37732]  INFO Camera camera_manager.cpp:223 Adding camera '\_SB_.PC00.XHCI.RHUB.HS01-1.1.3.2.3:1.0-145f:02e7' for pipeline handler uvcvideo
Available cameras:
1: External camera 'Trust QHD Webcam: Trust QHD Web' (\_SB_.PC00.XHCI.RHUB.HS01-1.1.3.2.3:1.0-145f:02e7)
```
