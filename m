From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-ffmpeg-codecs: 94.0.4606.50 -> 97.0.4692.56
Date: Tue, 04 Jan 2022 10:30:00 +0000
Message-ID: <153247.c1004693065@nixpkgs.nixlore.dev>
In-Reply-To: <153247@nixpkgs.nixlore.dev>
References: <153247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153247#issuecomment-1004693065
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If anyone can point me to another source I'm more than happy to amend the PR.
> 
> You might want to download https://downloads.vivaldi.com/stable/vivaldi-stable_5.0.2497.32-1_amd64.deb and unpack the `data.tar.xz` within. `opt/vivaldi/update-ffmpeg` seems to contain the relevant versions and links.
> 
> > All I know is Vivaldi was crashing constantly on any site with media present without this change.
> 
> From my own experience running the browser, it is unable to play media on the first run after install/update, and it seems to run the above mentioned script to fetch an updated copy of ffmpeg into the user's home directory under `$HOME/.local/lib/vivaldi`, it is not known what the copy under `opt/vivaldi/lib` is used for.
> 
> IMO it might be better to stop making ffmpeg-codec optional part of vivaldi and pull in the given version in the script directly within the build to make the build more reproducible.

That's extremely helpful - thanks! Update incoming shortly!

As for the ~/.local.lib/vivaldi though - I don't see that here at all:

```
chrisaw@thinkpad:~/ > find . -name 'vivaldi' -type d
./.cache/vivaldi
./.config/vivaldi
```

So I guess maybe that's just on other distros and here it's probably used as THE lib?

**Follow up 1:**

```
$ grep FFMPEG_VERSION_DEB ./opt/vivaldi/update-ffmpeg | grep -v echo
FFMPEG_VERSION_DEB=97.0.4692.45-0ubuntu0.18.04.1 # Internal FFMpeg version = 104707
    FFMPEG_URL_DEB=https://launchpadlibrarian.net/573431719/chromium-codecs-ffmpeg-extra_${FFMPEG_VERSION_DEB}_amd64.deb
    FFMPEG_URL_DEB=https://launchpadlibrarian.net/573639278/chromium-codecs-ffmpeg-extra_${FFMPEG_VERSION_DEB}_armhf.deb
    FFMPEG_URL_DEB=https://launchpadlibrarian.net/573632010/chromium-codecs-ffmpeg-extra_${FFMPEG_VERSION_DEB}_arm64.deb
```

So using this I should be able to simply fetch from:

https://launchpadlibrarian.net/573431719/chromium-codecs-ffmpeg-extra_97.0.4692.45-0ubuntu0.18.04.1_amd64.deb

Instead I get:

```
No Such Resource
```

Looks like the ffmpeg codecs which the latest vivaldi-stable build wants are not even present at the URL being described in that script. Please someone correct me here if I'm just overlooking something - didn't sleep very well so it's entirely possible I'm missing something obvious which a cup of coffee would help me find quickly! :+1: 

**Follow up 2:**

I've just raised this with the Vivaldi team as a bug with ref: VB-85676 -- I'll keep on top of it and update here with progress.

I can, however, see that the libffmpeg.so is already included in the vivaldi package at ./opt/vivaldi/lib/libffmpeg.so so it's highly likely that most users would never encounter the issue with update-ffmpeg because they already have a working lib.
