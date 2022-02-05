From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix libnvidia-container when running x-server on intel
Date: Sat, 05 Feb 2022 12:30:31 +0000
Message-ID: <132655.c1030614026@nixpkgs.nixlore.dev>
In-Reply-To: <132655@nixpkgs.nixlore.dev>
References: <132655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132655#issuecomment-1030614026
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I see two options:
1. Add the links to `systemd.tmpfiles.rules` in libnvidia-container (downside: need to add dependency for nvidia_x11)
2. Modify video/nvidia.nix to run (some of) its configuration code, even though nvidia is not configured as video driver (`config.services.xserver.videoDrivers`).

I prefer option 1, but can implement anything you recommend
