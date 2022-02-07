From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Mon, 07 Feb 2022 15:37:00 +0000
Message-ID: <91218.c1031604039@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-1031604039
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could anybody summarise what the status in NixOS 21.11 is?
> 
> Is screen sharing (individual-window, and whole-screen respectively) supposed/reported to work in Firefox and Chromium?

@nh2, Firefox works for me with 
```
  xdg.portal.wlr.enable = true;
  services.dbus.enable = true; # unsure if necessary; have not tested without it

  environment.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";
  };
```
on sway.

No-go with `chromium --enable-features=UseOzonePlatform --ozone-platform=wayland`: I can share chromium tabs, but sharing a screen forwards a blank one.
