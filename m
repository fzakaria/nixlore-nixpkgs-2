From: "Yureien" <Yureien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Thu, 07 Jul 2022 22:12:50 +0000
Message-ID: <176819.c1178284588@nixpkgs.nixlore.dev>
In-Reply-To: <176819@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#issuecomment-1178284588
X-GitHub-Login: Yureien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the delay, got caught up in some stuff. Now, it's able to use all the extra modules. I'll add a configuration option for some optional modules (ex. currently it uses both Wayland and X11, and also XFCE libs which aren't necessary for other systems). But does the package seem fine otherwise? Could you also suggest the "best" way to handle the optional dependencies? @SuperSandro2000 @06kellyjac 

@LinusDierheimer I didn't add xrandr and magick 6, I am assuming they'll work without those? I've not added osmesa either since it feels redundant with both egl and glx. There are some issues too which needs to be resolved via code (terminal is being detected as guake-wrapped, song/media not being detected atleast for Spotify, WM theme not working, etc.). I'll create issues for them and will try to create PRs if possible.

EDIT: The song not being detected was fixed by using `LD_LIBRARY_PATH` instead of using autopatchElfHook to update the DT_RPATH of the executables. Not sure why though, if anyone could explain that'd be really helpful!
