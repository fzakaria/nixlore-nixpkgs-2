From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [osu-lazer] The game cannot detect the tablet.
Date: Sat, 04 Nov 2023 21:52:46 +0000
Message-ID: <146636.c1793563639@nixpkgs.nixlore.dev>
In-Reply-To: <146636@nixpkgs.nixlore.dev>
References: <146636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146636#issuecomment-1793563639
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So turns out that manually adding opentabletdriver via `hardware.opentabletdriver.enable = true;` will kind of fix things... But osu is supposed to completely include opentabletdriver and make it irrelevant for most use cases, by packaging it inside of osu.

Probably because you also need to backlist the kernel modules that conflicts with OpenTabletDriver. The `hardware.opentabletdriver.enable` does this by default, however if you want to use without it you need to blacklist them manually.

> Also even with opentabletdriver the cursor tp's all over the place. So there is additional breakage there.

This is not the fault of the package very likely, probably a upstream issue. As far I remember, osu works fine in X11 but using any Wayland based window manager will break things unpredictability.
