From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Wed, 24 Jun 2020 12:33:30 +0000
Message-ID: <91218.c648792018@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-648792018
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jsravn I think the pipewire systemd user service is missing `DBUS_SESSION_BUS_ADDRESS` here - not sure about why it's not part of the environment of systemd user services… :thinking: 

Regarding `DISPLAY`, `WAYLAND_DISPLAY`, `SWAYSOCK` etc.: https://github.com/swaywm/sway/wiki/Systemd-integration provides some suggestions on how this can be done in a less racy way, which should probably put into the Sway module (and abandon the other hacks currently in our Wiki)
