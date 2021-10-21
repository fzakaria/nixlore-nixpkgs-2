From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: Init module Waydroid
Date: Thu, 21 Oct 2021 05:50:20 +0000
Message-ID: <141076.c948279010@nixpkgs.nixlore.dev>
In-Reply-To: <141076@nixpkgs.nixlore.dev>
References: <141076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141076#issuecomment-948279010
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(probably related to waydroid packaging).

I did this:
- rebuild system with this module and xanmod kernel (5.14.9) (`nixos-rebuild -I nixpkgs=https://github.com/cajum/nixpkgs/archive/waydroid-modules.tar.gz boot`)
- sudo waydroid init (downloads lineageos from the internet)
- sudo systemctl start waydroid-container.service
- sudo waydroid log

In the log I see this:

waydroid log excerpt
```
modprobe: FATAL: Module binder_linux not found in directory /run/current-system/kernel-modules/lib/modules/5.14.7
(3168731) [23:12:55] Failed to load binder driver
(3168731) [23:12:55] modprobe: FATAL: Module binder_linux not found in directory /run/current-system/kernel-modules/lib/modules/5.14.7
(3168731) [23:12:55] ERROR: Binder node "binder" for waydroid not found
(3168731) [23:12:55] See also: <https://github.com/waydroid>
(3168731) [23:12:55] Traceback (most recent call last):
  File "/nix/store/61w69pjkqkciq2pn56sbmq199rmhs14c-waydroid-1.1.1/lib/python3.9/site-packages/tools/__init__.py", line 49, in main
    actions.init(args)
  File "/nix/store/61w69pjkqkciq2pn56sbmq199rmhs14c-waydroid-1.1.1/lib/python3.9/site-packages/tools/actions/initializer.py", line 85, in init
    setup_config(args)
  File "/nix/store/61w69pjkqkciq2pn56sbmq199rmhs14c-waydroid-1.1.1/lib/python3.9/site-packages/tools/actions/initializer.py", line 77, in setup_config
    helpers.drivers.setupBinderNodes(args)
  File "/nix/store/61w69pjkqkciq2pn56sbmq199rmhs14c-waydroid-1.1.1/lib/python3.9/site-packages/tools/helpers/drivers.py", line 129, in setupBinderNodes
    raise OSError('Binder node "binder" for waydroid not found')
OSError: Binder node "binder" for waydroid not found
```
It's unclear to me why it's trying to look in the folder `5.14.7`, since I only have a folder `5.14.9-xanmod1-cacule`.

Modprobing the module myself seems to work fine. Which makes it even weirder, since I would assume that the same modprobe is used on the same kernel...?

I need to read more documentation to get it up and running further, I guess.
