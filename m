From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: suddenly no image output
Date: Sun, 04 Feb 2024 16:17:54 +0000
Message-ID: <176915.c1925810521@nixpkgs.nixlore.dev>
In-Reply-To: <176915@nixpkgs.nixlore.dev>
References: <176915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176915#issuecomment-1925810521
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: Actually looking closer, not quite the same error, probably not related. Sorry for the noise.

Old comment, probably not the same thing
Similar issue on my Framework 13 AMD on x11 and kernel 6.7.2, reliably reproduced by plugging in an external HDMI screen, activating via `arandr`, then deactivating.

Screen hangs (one time it went all white, one time it just froze on the last image), nothing is responsive except power off. Journalctl shows the following message dozens of times until power off:
```
amdgpu 0000:c1:00.0: [drm] *ERROR* Error queueing DMUB command: status=2
amdgpu 0000:c1:00.0: [drm] *ERROR* Error queueing DMUB command: status=2
```
Haven't tried messing with the linux-firmware version yet.
