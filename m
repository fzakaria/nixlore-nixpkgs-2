From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications over-scaled on HiDPI display
Date: Thu, 27 Aug 2020 15:21:28 +0000
Message-ID: <96055.c682017260@nixpkgs.nixlore.dev>
In-Reply-To: <96055@nixpkgs.nixlore.dev>
References: <96055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96055#issuecomment-682017260
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were [changes upstream](https://doc.qt.io/qt-5/whatsnew514.html#qt-gui-module) to HiDPI support in Qt 5.14. The linked changelog suggests some environment variables you could try. In particular, you might make sure that `QT_AUTO_SCREEN_SCALE_FACTOR` is not set. You might also look at `QT_SCREEN_SCALE_FACTORS` to make sure that global scaling is _actually_ disabled.

This is somewhat strange, but on my physical HiDPI display, I don't see any overscaling. Actually, I have to enable global scaling to get readable text, but I tried it with global scaling disabled for debugging. The only scaling problem I have is that the desktop (including tray icons and cursor) doesn't seem to be scaled correctly. :thinking:
