From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zeal:_unstable-2021-12-25_=E2=86=92_unstable-20?= =?utf-8?q?22-10-02?=
Date: Mon, 21 Nov 2022 03:01:24 +0000
Message-ID: <202103.c1321389563@nixpkgs.nixlore.dev>
In-Reply-To: <202103@nixpkgs.nixlore.dev>
References: <202103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202103#issuecomment-1321389563
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with qt6 is that the applications look like crap under KDE because the theme isn't picked up automatically. I'm much more in favour of doing something like this instead:
```nix
{
  zeal-qt5 = libsForQt5.callPac......;
  zeal-qt6 = qt6Packages.callPac......;
  zeal = zeal-qt5;
}
```
At least people have a choice between TheNewHotness and Doesn'tLookLikeTheRedHeadedStepChild.

At least as long as upstream supports both.

A different example is something like Calibre that has moved to Qt6 dropping Qt5 support where we obviously don't have a choice.
