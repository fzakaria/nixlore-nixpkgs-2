From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Sun, 26 Dec 2021 05:58:08 +0000
Message-ID: <95831.c1001110648@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#issuecomment-1001110648
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For some reason, the running R process is owned by user `rstudio-server` instead of the intended user.
> 
> Who's the "intended user?" Generally with services they're run under a unique UID and GID to isolate them from other accounts on the system, and `DynamicUser` does this for us. We could parameterise a run user and group instead which would allow running as any specified user.

On Debian, if I navigate to localhost:8787, there's a login prompt allowing one to enter shell credentials and then the spawned `rsession` is run as that user rather than as `rstudio-server` (allowing home directories, file permissions etc to work as expected, and preventing the user from manipulating rstudio-server state, which is a security issue).  I naively tried adding PAM to this module (with/without `rootOK = true;` which seems like it might be required here) but it didn't help.
