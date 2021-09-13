From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] X11 fractional scaling patch for gnome-control-center and mutter #137549
Date: Mon, 13 Sep 2021 14:59:12 +0000
Message-ID: <137556.c918280568@nixpkgs.nixlore.dev>
In-Reply-To: <137556@nixpkgs.nixlore.dev>
References: <137556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137556#issuecomment-918280568
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, from what I know the Gnome team is against fractional scaling because it's just slower than unscaled output.

Though without these patches many modern displays are just unusable under X11 - everything is either too huge (with 200% scaling on my HP Z32) or too small (with 100% scaling) or just broken (when people try to mitigate lack of fractional scaling by altering font scaling).

> who will update them for the upcoming GNOME 41?

I guess Ubuntu/Debian folks will continue maintaining this patchset - without it Gnome is just unusable on many displays. I believe they would be happy not to but there is no choice. Also I believe that there were no changes for about two years, there is a chance that these patches will work on 41 as is.

> t might not cause any side effects on Ubuntu’s heavily patched GNOME but that might only be because they also have some other patch that we lack. 


Maybe instead of shipping these patches unconditionally we may introduce a flag (like gnome.mutter.x11FractionalScaling=true)?
You may check the code, these patches do nothing when fractional scaling setting is disabled.
