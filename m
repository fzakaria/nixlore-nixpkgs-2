From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cage: 0.1.2.1 -> 0.1.3
Date: Thu, 29 Apr 2021 19:28:55 +0000
Message-ID: <119615.c829527692@nixpkgs.nixlore.dev>
In-Reply-To: <119615@nixpkgs.nixlore.dev>
References: <119615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119615#issuecomment-829527692
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I gave up trying to bisect this - there was some other issues which made this pretty much impossible to bisect.

Ok but thanks for the attempt :)

> It might be related to the WAYLAND_DISPLAY changes - see #119445 (comment) for context.

I also wondered about that but that change was only in Sway and the test checks for `/run/user/${toString user.uid}/wayland-0.lock` so it should be fine.

I've tried out a few things (`programs.xwayland.enable=true`, using Wayland terminals like weston-terminal and foot, and setting `Restart=on-failure` for the systemd services but Cage always segfaults).

However when I use the Cage module on my test PC everything works. So either I'm having something else enabled that's required or it only fails inside the VM, e.g. due to different GPU drivers.
