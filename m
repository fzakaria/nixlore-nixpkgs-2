From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-ffmpeg-codecs: 94.0.4606.50 -> 97.0.4692.56
Date: Tue, 04 Jan 2022 13:53:45 +0000
Message-ID: <153247.c1004829960@nixpkgs.nixlore.dev>
In-Reply-To: <153247@nixpkgs.nixlore.dev>
References: <153247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153247#issuecomment-1004829960
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for the ~/.local.lib/vivaldi though - I don't see that here at all:
> 
> ```
> chrisaw@thinkpad:~/ > find . -name 'vivaldi' -type d
> ./.cache/vivaldi
> ./.config/vivaldi
> ```
> 
> So I guess maybe that's just on other distros and here it's probably used as THE lib?

I'm on NixOS unstable, I have `~/.local/lib/vivaldi/` present. I can delete the directory and when vivaldi is restarted it will automatically fetch ffmpeg. It will prompt me about the missing codecs nonetheless but nothing crashes. It gives the same result as running `./update-ffmpeg --user`.

> So using this I should be able to simply fetch from:
> 
> https://launchpadlibrarian.net/573431719/chromium-codecs-ffmpeg-extra_97.0.4692.45-0ubuntu0.18.04.1_amd64.deb
> 
> Instead I get:
> 
> ```
> No Such Resource
> ```
> 
> Looks like the ffmpeg codecs which the latest vivaldi-stable build wants are not even present at the URL being described in that script. Please someone correct me here if I'm just overlooking something - didn't sleep very well so it's entirely possible I'm missing something obvious which a cup of coffee would help me find quickly!

This ain't an urgent bug don't loose sleep over this! Following what I've mentioned above, from the fetched ffmpeg it seems like the one from snap store is in use. Ubuntu is leaning towards snaps in recent years, they have stopped updating the chromium ffmpeg package for any releases after 18.04 from what I observe. If you look at their update script carefully there is a fallback mechanism should the deb not exist, in which the snap version will be used instead. Given that canonical is placing their bets heavily on snaps, it seems like a viable source in the near future.

> **Follow up 2:**
> 
> I've just raised this with the Vivaldi team as a bug with ref: VB-85676 -- I'll keep on top of it and update here with progress.
> 
> I can, however, see that the libffmpeg.so is already included in the vivaldi package at ./opt/vivaldi/lib/libffmpeg.so so it's highly likely that most users would never encounter the issue with update-ffmpeg because they already have a working lib.

The ffmpeg included is available in the path, but it seems likely that vivaldi looks for them at hardcoded locations. I doubt they will consider it a bug given that they have seen it coming and hence had snap as a backup source.
