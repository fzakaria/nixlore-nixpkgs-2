From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add some systemd security options
Date: Thu, 12 Nov 2020 11:46:36 +0000
Message-ID: <98176.c726028843@nixpkgs.nixlore.dev>
In-Reply-To: <98176@nixpkgs.nixlore.dev>
References: <98176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98176#issuecomment-726028843
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am testing with a service placed in `/run/systemd/system`. 

Adding `char-drm` to `DeviceAllow` fixed the previous error, now I have a new one:

```
Nov 12 12:45:16 media ffmpeg[17976]: [AVHWDeviceContext @ 0x10a8280] libva: /run/opengl-driver/lib/dri/iHD_drv_video.so has no function __vaDriverInit_1_0
Nov 12 12:45:16 media ffmpeg[17976]: [AVHWDeviceContext @ 0x10a8280] libva: /run/opengl-driver/lib/dri/i965_drv_video.so has no function __vaDriverInit_1_0
Nov 12 12:45:16 media ffmpeg[17976]: [AVHWDeviceContext @ 0x10a8280] Failed to initialise VAAPI connection: -1 (unknown libva error).
Nov 12 12:45:16 media ffmpeg[17976]: Device creation failed: -5.
Nov 12 12:45:16 media ffmpeg[17976]: Failed to set value '/dev/dri/renderD128' for option 'vaapi_device': Input/output error
Nov 12 12:45:16 media ffmpeg[17976]: Error parsing global options: Input/output error
```
