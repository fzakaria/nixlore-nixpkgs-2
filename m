From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.wrapQtAppsHook: remove dependencies: qtbase qtwayland
Date: Thu, 06 Jul 2023 19:40:14 +0000
Message-ID: <174946.c1624216418@nixpkgs.nixlore.dev>
In-Reply-To: <174946@nixpkgs.nixlore.dev>
References: <174946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174946#issuecomment-1624216418
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we please remove the 'xcb' backends as well, as it bloats all qt derivations for me on wayland. 

As a matter of fact why do we not remove all platform plugin. Per default that seems to be eglfs, linuxfb, minimal, minimalegl, offscreen, vkkhrdisplay, vnc and xcb, so there is still a lot of bloat to remove.

It might force users to rebuild all qt applications if they want to use qt at all, but it makes the derivation very small, which seems the main goal here. It is their fault to choose to run a bloaty graphical user interface to begin with.
