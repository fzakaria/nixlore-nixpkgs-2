From: "jdnixx" <jdnixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/libinput: change mouse device defaults
Date: Tue, 09 Feb 2021 23:45:32 +0000
Message-ID: <110350.c776322043@nixpkgs.nixlore.dev>
In-Reply-To: <110350@nixpkgs.nixlore.dev>
References: <110350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110350#issuecomment-776322043
X-GitHub-Login: jdnixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Now, the touchpad is still fine but the mouse does this weird thing where after a few seconds of inactivity, upon moving it it seems to be totally disabled for ~2s before finally waking up and functioning again.
> 
> Looks like USB power saving. Do you use powertop, TLP or something like this? They have USB power savings enabled at a pretty aggressive mode.
> 
> > the extra side buttons (everything besides left/right/middle,scroll/back/forward) doesn't work.
> 
> This may be related to PR #108909. But like the PR said, you need to configure your mouse separately. If you want exactly same behavior between mouse and touchpad, you can have something like this in your config:
> 
> ```nix
> let
>   libinputConfig = {
>     naturalScrolling = true;
>     ...
>   };
> in {
>   xserver.libinput.touchpad = libinputConfig // { accelProfile = "adaptative"; };
>   xserver.libinput.mouse = libinputConfig // { accelProfile = "flat"; };
> }
> ```
> 
> If this doesn't work them it is probably not #108909, maybe some other PR for libinput or something else.
> 
> P.S.: this PR can't be at fault since it is not merged.

Lol my bad, you're absolutely right I didn't even notice. Think I just searched the issues and clicked the first thing with libinput in the title, "that has to be it"... haha thank you anyway. That was helpful, powertop was indeed the culprit with the sleeping thing; still investigating the buttons but I'm still a newb to nix the language and coincidentally always wondered how to merge options like that.
