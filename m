From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest: 5.12.12 -> 5.13
Date: Fri, 02 Jul 2021 19:52:26 +0000
Message-ID: <128785.c873226006@nixpkgs.nixlore.dev>
In-Reply-To: <128785@nixpkgs.nixlore.dev>
References: <128785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128785#issuecomment-873226006
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke `nvidiaPackages.stable` on `latest`. It seems `nvidia 460.67` doesn't build against `linux 5.13` without [these patches](https://forums.developer.nvidia.com/t/460-67-incompatible-with-kernel-5-13-at-the-moment/177543). `nvidiaBeta` does, but is not usable for prime users at the moment because [X crashes when a second screen is attached](https://forums.developer.nvidia.com/t/470-42-01-and-earlier-geforce-940m-optimus-xorg-crash-in-nvidia-drv-so-nvidiaunlock-0x40b654-gnome-session-with-3d-fullscreen-application/181876)

We should probably emit a warning around `_latest` stating that you will likely be broken every kernel release, dependening on module usage.
