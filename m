From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: better defaults for hardware acceleration
Date: Tue, 31 May 2022 14:27:30 +0000
Message-ID: <175439.c1142209891@nixpkgs.nixlore.dev>
In-Reply-To: <175439@nixpkgs.nixlore.dev>
References: <175439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175439#issuecomment-1142209891
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the different parameters, however i have not managed to get jellyfin to transcode without setting `privateDevices=false`

Upstream also essentially gave up: https://github.com/jellyfin/jellyfin/commit/dd8b9e9d2367893f2865d07dbe3a11c1adf6c631#diff-3d806a09406ac27e205da315a5f9ad987eec663f657b3dda296b4712c8a73d73R27

according to https://github.com/NixOS/nixpkgs/pull/163491#issuecomment-1064385734 adding nvidia-specific whitelisting works, however i cannot get it running for vaapi with my intel card.

Error:

```
[AVHWDeviceContext @ 0x1d119c0] No VA display found for device /dev/dri/renderD128.
Device creation failed: -22.
Failed to set value '/dev/dri/renderD128' for option 'vaapi_device': Invalid argument
Error parsing global options: Invalid argument
```

adding "render" supplementaryGroup is mandatory for transcoding to work
