From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pineflash: init at 0.5.4
Date: Mon, 30 Dec 2024 19:32:44 +0000
Message-ID: <243312.c2565845743@nixpkgs.nixlore.dev>
In-Reply-To: <243312@nixpkgs.nixlore.dev>
References: <243312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243312#issuecomment-2565845743
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops. I just found this PR.
I had opened gh-369458.

The 0 exit status with no stack trace was in part an [upstream bug](https://github.com/Spagett1/pineflash/issues/57#issuecomment-1686110530), which should be [fixed](https://github.com/Spagett1/pineflash/pull/83) in the next version.

`strace` revealed it to be crashing after searching for `libxkbcommon-x11.so` and `libGL.so`; patching the `pkexec` path and adding those to buildInputs and rpath resolved that specific issue.

How should we go about merging these—can anyone test if either of these function for them currently? My PR doesn’t have the desktop icons currently, and has not been tested on Darwin, but functions for me with X11 Cinnamon on `x86_64-linux`.

Note: The license is now out of date here, it was changed to [gpl2Only](https://github.com/Spagett1/pineflash/blob/master/LICENSE).
