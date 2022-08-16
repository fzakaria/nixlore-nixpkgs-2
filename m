From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: fix adding xdg-open to PATH
Date: Tue, 16 Aug 2022 15:52:35 +0000
Message-ID: <186982.c1216827356@nixpkgs.nixlore.dev>
In-Reply-To: <186982@nixpkgs.nixlore.dev>
References: <186982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186982#issuecomment-1216827356
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think something on my system was indirectly including `xdg-open` in my `PATH` before, so I didn't notice the problem before now.

A bunch of other apps in nixpkgs hard-code it too. Why would you need to swap out `xdg-open` at runtime? I think we should be hard-coding it whenever an application expects it to exist. It's basically just a proxy to whatever you have globally configured, in the same way `dbus.lib` is hard-coded for applications that use dbus.
