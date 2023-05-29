From: "faithanalog" <faithanalog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: the installer doesnt install plasma correctly when you tell it to install plasma at least on nouveau
Date: Mon, 29 May 2023 09:14:52 +0000
Message-ID: <234065.c1566814557@nixpkgs.nixlore.dev>
In-Reply-To: <234065@nixpkgs.nixlore.dev>
References: <234065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234065#issuecomment-1566814557
X-GitHub-Login: faithanalog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so the hd 7770 is a weird GPU that's supported by both the `radeon` and `amdgpu` drivers. by default it uses the `radeon` driver. under `radeon` everything works fine. if we switch it to the `amdgpu` by adding `radeon.si_support=0 amdgpu.si_support=1` to our kernel cmdline, we get this same issue where the display manager doesn't come up properly.

we were able to get the display manager to come up by logging into the TTY and manually restarting the display manager service with systemctl, and wayland/xorg sessions both work fine with it. anyways we can add a logfile from the display manager crashing later, and we can also test it against our computer with a much newer amdgpu-only card. don't have any AMD iGPUs to test against, but will report back
