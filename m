From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angelfish: init at 1.8.0
Date: Mon, 29 Mar 2021 20:01:26 +0000
Message-ID: <115368.c809672822@nixpkgs.nixlore.dev>
In-Reply-To: <115368@nixpkgs.nixlore.dev>
References: <115368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115368#issuecomment-809672822
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I now assume this is a normal behaviour, though unintuitive. With `gnome` things it looks under Adwaita too.
> 
> Though it seems weird to me how it looks through the breeze icon theme output, but only for hicolor. ¯\_(ツ)_/¯

Okay, this actually makes sense to me. There are two things involved here:

1. It needs to find the current theme. It looks at `XDG_CURRENT_DESKTOP` and uses that to decide how to look up the current theme information. Depending on the value, it picks up the name of the current _icon_ theme in some way. If it doesn't recognize the value of `XDG_CURRENT_DESKTOP`, it falls back to the icon theme `hicolor` (as specified by XDG).
2. Now it has the icon theme name, so it looks through all the `XDG_DATA_DIRS` to find any entry with a subdirectory `icons/$theme_name`. `breeze-icons` is on the `XDG_DATA_DIRS` path because of the wrapper, but it looks under `hicolor` because that is the fallback icon theme name.

So, I think it's doing the right thing here, except it can't get the icon theme name for `xfce4`. I don't know if that is supported upstream or not.
