From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacious: add support for GTK2
Date: Thu, 27 Jan 2022 03:07:55 +0000
Message-ID: <155396.c1022804031@nixpkgs.nixlore.dev>
In-Reply-To: <155396@nixpkgs.nixlore.dev>
References: <155396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155396#issuecomment-1022804031
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Couple of things here:
> 
>     1. adding GTK2 when we're trying to drop GTK2 is really a step in the wrong direction (no wayland, no hidpi, added dependecies for no gain).

My opinion about this: once we remove GTK2 from the repositories we can also remove this. However we still support it, so adding support should cause any issues. The patch is minimal.

>     2. small issue - `enableParallelBuilding` is pointless. It's already set to `true` by default when using `libsForQt5.mkDerivation`

I am sure it is not. Try to remove this line and you can clearly see the compile times skyrocket.

> 
> The arguments for a GTK2 version could be: a. It has more features than the Qt version b. The Qt version is a preview or otherwise not quite ready yet c. You need to build an extremely slimmed down OS without any Qt dependencies
> 
> But as neither of these are the case (a and b are false and the GTK version still carries the Qt dependencies),
> 
> I just don't see any reason for doing this. Just because upstream supports it isn't a compelling reason in my book when there are arguments against.

If people are interested in GTK2 and upstream supports it why not? I would understand if this was a patch that add tons of lines to support this feature. However this is literally a 8 line patch, and the code is very clear if we eventually want to remove GTK2 completely.
