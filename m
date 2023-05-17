From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: 0.3.4 -> 0.3.5
Date: Wed, 17 May 2023 00:37:25 +0000
Message-ID: <227382.c1550526301@nixpkgs.nixlore.dev>
In-Reply-To: <227382@nixpkgs.nixlore.dev>
References: <227382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227382#issuecomment-1550526301
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Builds on Mac OS, but I get the following error:
> 
> I tested it on Darwin. I think you forgot to start spotifyd with your credentials.

Indeed, with credentials supplied it works. But since it works also without credentials for me running the official builds on non-nix machines¹ I would consider this a bug if not:
- for some reason it is always necessary to supply credentials on Mac OS, even with official builds of spotifyd (as mentioned and explained in my previous post on this, I cannot test this); and
- nixpkgs-supplied spotifyd works without credentials on Linux.

(Since I no longer use nixpkgs-supplied spotifyd I will not investigate this further, nor open an issue—it is a non-issue for me—but perhaps this information will be of help to someone sometime.)

¹ Currently I use the official spotifyd builds on two Raspberry Pis: the armv6 build on a Pi 1 Model B Rev 2 and the armhf build on a Pi 3 Model B+ Rev 1.3. On both of these spotifyd does not need credentials but runs in “discovery mode” (which is convenient if you want guests to be able to connect). Relevant log from the systemd service startup:

```
May 11 16:56:19 rpi1b-rev2 spotifyd[462]: No config file specified. Running with default values
May 11 16:56:19 rpi1b-rev2 spotifyd[462]: No username specified. Checking username_cmd
May 11 16:56:19 rpi1b-rev2 spotifyd[462]: No username_cmd specified
May 11 16:56:19 rpi1b-rev2 spotifyd[462]: No password specified. Checking password_cmd
May 11 16:56:19 rpi1b-rev2 spotifyd[462]: No password_cmd specified
May 11 16:56:19 rpi1b-rev2 spotifyd[462]: No proxy specified
May 11 16:56:19 rpi1b-rev2 spotifyd[462]: Using software volume controller.
May 11 16:56:19 rpi1b-rev2 spotifyd[462]: no usable credentials found, enabling discovery
```
