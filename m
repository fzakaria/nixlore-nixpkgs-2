From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications over-scaled on HiDPI display
Date: Thu, 27 Aug 2020 16:18:57 +0000
Message-ID: <96055.c682050269@nixpkgs.nixlore.dev>
In-Reply-To: <96055@nixpkgs.nixlore.dev>
References: <96055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96055#issuecomment-682050269
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel
> Actually, I do see some overscaling, but it's not consistent. 

Yeah... For me, just Dolphin and Konsole have the issue, which can be most common used apps.

> In particular, you might make sure that `QT_AUTO_SCREEN_SCALE_FACTOR` is not set. You might also look at `QT_SCREEN_SCALE_FACTORS` to make sure that global scaling is actually disabled.

They are both not set (also not occur in nixpkgs or wrappers). And I did some other tests on `dolphin`:
- `QT_AUTO_SCREEN_SCALE_FACTOR=0` results in normal (expected) scale. `1` or unset cause overscale.
  Maybe it's on by default now?
- `QT_SCREEN_SCALE_FACTORS=1` or `2` or unset cause overscale. (Seems current (over)scale is 2.)
  `1.5` results in expected scale. (Why isn't it to be `1.5*1.5=2.25`? Does it ignore `xserver.dpi`?)
- `QT_AUTO_SCREEN_SCALE_FACTOR` only takes effect when `QT_SCREEN_SCALE_FACTORS=1` or unset.
  Otherwise, the given scale factors is used.
