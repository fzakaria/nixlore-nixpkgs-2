From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia: driver/library version mismatch
Date: Wed, 22 Sep 2021 21:51:11 +0000
Message-ID: <138943.c925356315@nixpkgs.nixlore.dev>
In-Reply-To: <138943@nixpkgs.nixlore.dev>
References: <138943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138943#issuecomment-925356315
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my experience this means "time to reboot". This happens when your running kernel is using a different nvidia driver than the driver you have most recently done a nixos-rebuild with.

Alternatively we could make nvidia-smi pick up the cuda driver from /run/opengl-driver/lib using addOpenGLRunpath. I am not sure if this is the correct behavior in this case, as nvidia-smi ships with the driver.

Note that this is not NixOS-specific, and is the same as what you'd get on any other distro. If you apt-get upgrade, the nvidia-smi executable updates to use the new driver, but the kernel (and nvidia driver) are still the old one until you reboot. So nvidia-smi fails with the same message.
