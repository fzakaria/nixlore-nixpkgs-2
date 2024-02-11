From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Sun, 11 Feb 2024 03:10:43 +0000
Message-ID: <189851.c1937406070@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1937406070
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For i3 users: make sure `services.xserver.windowManager.i3.updateSessionEnvironment` is on so your portals get env vars.

If that still doesn't work your portal might be starting before the environment gets updated due to a timing issue. I have a bodge for it here you can apply https://github.com/LunNova/nixos-configs/blob/abb5e7e8f124fd2680e05b3bd74f73983b4dcd2d/nixpkgs-patches/graphical-session-delay.patch but it feels too jank to make into a PR.
