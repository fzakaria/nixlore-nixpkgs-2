From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Fri, 18 Mar 2022 19:56:45 +0000
Message-ID: <155044.c1072754420@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-1072754420
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gdm is now using wayland by default

Ah, that's it.

> This looks like an upstream Xwayland issue, it doesn't have a way to configure this or support loading a config file as far as I can see.

It can be configured, but only at build time IIRC.
If you do this
```
programs.xwayland.enable = true;
fonts.fontDir.enable = true;
```
xwayland should be rebuilt with a font path pointing to a directory containing all your fonts.
