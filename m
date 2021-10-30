From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libselinux doesn't cross-compile from i686
Date: Sat, 30 Oct 2021 23:44:31 +0000
Message-ID: <143903.c955608654@nixpkgs.nixlore.dev>
In-Reply-To: <143903@nixpkgs.nixlore.dev>
References: <143903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143903#issuecomment-955608654
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like buildroot has a simple for fix - we can provide the host ARCH explicitly:

https://git.busybox.net/buildroot/commit/?id=cfa74ee3218d4a39615870abb72a0b15bf21eba4

I will open a PR for this shortly.

I would suggest also filing an upstream issue in libselinux for this, as using uname to detect the host platform is clearly incorrect.
