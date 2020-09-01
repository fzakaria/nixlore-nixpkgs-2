From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications over-scaled on HiDPI display
Date: Tue, 01 Sep 2020 01:16:36 +0000
Message-ID: <96055.c684133290@nixpkgs.nixlore.dev>
In-Reply-To: <96055@nixpkgs.nixlore.dev>
References: <96055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96055#issuecomment-684133290
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As always, [ArchWiki](https://wiki.archlinux.org/index.php/HiDPI#Qt_5) has lots of information.

On the "bad" configuration, I have:

- `PLASMA_USE_QT_SCALING` is unset
- `QT_SCREEN_SCALE_FACTORS=HDMI-A-0=2;DVI-D-0=2;VGA-0=2;`
- `QT_AUTO_SCREEN_SCALE_FACTOR=0`
- `QT_SCREEN_SCALE_FACTOR` is unset

On the "good" configuration, I have:

- `PLASMA_USE_QT_SCALING=1`
- `QT_SCREEN_SCALE_FACTORS=DisplayPort-0=2;DisplayPort-1=2;DisplayPort-2=2;`
- `QT_AUTO_SCREEN_SCALE_FACTOR` is unset
- `QT_SCREEN_SCALE_FACTOR` is unset

The really weird thing is that `startplasma-x11` sets `QT_AUTO_SCREEN_SCALE_FACTOR=0`, so I don't know when it gets unset. I also can't figure out who sets `PLASMA_USE_QT_SCALING`.
