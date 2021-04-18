From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Core dump at login when using `services.xserver.extraLayouts`
Date: Sun, 18 Apr 2021 22:36:20 +0000
Message-ID: <119811.c822073584@nixpkgs.nixlore.dev>
In-Reply-To: <119811@nixpkgs.nixlore.dev>
References: <119811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119811#issuecomment-822073584
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you still experimenting with your layout it may be useful to test it without rebuilding xkb.
It wouldn't surprise me if an invalid layout could crash programs: they're not meant to be edited by users, so there are probably few sanity checks. 

To test the layout on the fly, try something like this:
1. `mkdir -p ~/xkb/symbols`
2. `cp /path/to/hu_attila ~/xkb/symbols/`
3. `setxkbmap -I$HOME/xkb hu_attila -print | xkbcomp -I$HOME/xkb - $DISPLAY`

This should compile the layout and set it as the current one.
It will also print useful warnings and errors.
