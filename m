From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xdg/xdg-open: init
Date: Wed, 07 Sep 2022 15:32:31 +0000
Message-ID: <187293.c1239546947@nixpkgs.nixlore.dev>
In-Reply-To: <187293@nixpkgs.nixlore.dev>
References: <187293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187293#issuecomment-1239546947
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general being able to replace the version of xdg-open on your system with something not from xdg-utils is useful. There's also [handlr](https://github.com/chmln/handlr) and [xdg_open_ng](https://git.syndicate-lang.org/ehmry/xdg_open_ng), it's not unusual to want to swap your xdg-open implementation. Having a shell script called 'xdg-open' on path is the API that programs expect, and xdg-utils is not the only source of an implementation of it in the wild.

In my mind "xdg-open-with-portal" is a package that provides the `xdg-open` API and its implementation always uses dbus to ask the xdg portal to open an app. It's very simple, and doesn't contain most of the functionality of xdg-utils xdg-open, because that's now the portal's job. Since it assumes a portal exists it can be very minimal. It isn't derived from xdg-utils or a copy/paste job from upstream, it's a simple shell script I wrote for this use case. I think it fits into the same category as `handlr` or `xdg_open_ng`.

Separately, it'd be good to get xdg-utils to support some env var to tell it to always use the portal to open things, and to add support for opening files through the portal, but I don't think that should prevent adding a nixos module which controls which implementation of xdg-open you have on your PATH, or that it should prevent having a simple shell script impl of xdg-open that uses the portal.
