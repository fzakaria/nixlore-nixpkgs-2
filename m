From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, thunderbird, librewolf: Enable wayland support by default
Date: Wed, 16 Nov 2022 20:35:19 +0000
Message-ID: <201359.c1317635826@nixpkgs.nixlore.dev>
In-Reply-To: <201359@nixpkgs.nixlore.dev>
References: <201359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201359#issuecomment-1317635826
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was baffled to find out that I'd been using Firefox with XWayland all the time. As of 2022, I'd expect applications to use Wayland by default if they support it.

Then that should be taken up with Mozilla.

> Since this is just an environment variable and not a compile flag, and that setting it does not affect X11 support, I am not concerned about licensing stuff.

The method does not really matter. `GTK_USE_PORTAL` was also an environment variable and it lead to a massive slowdown of some users’ boot that was difficult to pinpoint. The issue is that we would be potentially making a non-trivial change in behaviour.

And since Mozilla only allows us to use the Firefox trademark as long as our changes do not break their product, it is our responsibility to make sure that any changes are in fact non-breaking, if we want to keep using the Firefox branding.

At minimum, we should probably find out why exactly it is not enabled by default. But final decision whether the change would be fine with Mozilla can only be done by Nixpkgs Firefox maintainers, hoping that their mental model of Mozilla is good enough.
