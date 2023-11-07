From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Telegram on Wayland doesnt use system cursor theme.
Date: Tue, 07 Nov 2023 00:53:56 +0000
Message-ID: <181176.c1797100475@nixpkgs.nixlore.dev>
In-Reply-To: <181176@nixpkgs.nixlore.dev>
References: <181176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181176#issuecomment-1797100475
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dug into this a bit, I can't figure out what tries to load libXcursor yet, but:
- running telegram with `LD_DEBUG=libs` shows libXcursor being loaded; it also seems like it is in RUNPATH, but I can't see it with chrpath (most likely it's in the rpath of a dependency or something loaded by dlopen)
- telegram does not seem to call into libXcursor at all (according to ltrace), so it's probably the wrong place to look (unless it's being used as a fallback or something else)

For what it's worth, I can't repro this bug (on sway).
