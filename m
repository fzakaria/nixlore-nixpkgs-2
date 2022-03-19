From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Sat, 19 Mar 2022 13:49:56 +0000
Message-ID: <155044.c1073013880@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-1073013880
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it still doesn't work.

I also tried adding
```
programs.xwayland.defaultFontPath = "/run/current-system/sw/share/X11/fonts,${pkgs.ghostscript}/share/ghostscript/fonts";
```
still without luck. In all cases querying the X server with `xset -q` always reports that it only knows the "built-ins" font paths (without detailing which ones).
