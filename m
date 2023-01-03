From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waydroid: 1.3.3 -> 1.3.4
Date: Tue, 03 Jan 2023 19:22:17 +0000
Message-ID: <206833.c1370140149@nixpkgs.nixlore.dev>
In-Reply-To: <206833@nixpkgs.nixlore.dev>
References: <206833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206833#issuecomment-1370140149
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 sh not being found by waydroid-container.service is still an issue even if all NixOS systems have a `/bin/sh`. As it happens the service doesn't have in its PATH neither `/run/current-system/sw/bin` nor `/bin`. This issue is visible only when initializing Waydroid. `sudo systemctl stop waydroid-container.service && sudo rm -rf /var/lib/waydroid ~/.local/share/waydroid && sudo systemctl start waydroid-container.service && waydroid first-launch` should trigger the bug.
