From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm-mini-greeter not starting none+bspwm session
Date: Mon, 11 Jan 2021 11:23:48 +0000
Message-ID: <108289.c757888456@nixpkgs.nixlore.dev>
In-Reply-To: <108289@nixpkgs.nixlore.dev>
References: <108289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108289#issuecomment-757888456
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS uses the notion of `DE+WM` from what I can tell (I started using it on graphical systems ~2 weeks ago), so you could have `xfce+bspwm` for example. In my case I was starting X for the first time so I had no `~/.dmrc` referencing any session types. My `/usr/share/xsessions/` folder did only contain one file `none+bspwm.desktop`.

It seems that this bug then is specific to first X startup, where the default session type as specified in `services.xserver.displayManager.defaultSession` is not correctly picked up by LightDM. I am not familiar with LightDM, but is there a way to specify the systemwide default if `~/.dmrc` is not found?
