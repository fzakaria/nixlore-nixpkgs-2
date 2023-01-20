From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gtk*: look for config files in /etc/
Date: Fri, 20 Jan 2023 17:21:22 +0000
Message-ID: <210824.c1398701590@nixpkgs.nixlore.dev>
In-Reply-To: <210824@nixpkgs.nixlore.dev>
References: <210824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210824#issuecomment-1398701590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This may be obvious to GTK folks, but why is this change something we want?

Added the motivation to the PR body. Forgot that first. Also @laalsaas already answered it, too.

> removed entirely, like the version interpolation.

Thats the only one. To nativeBuildInputs was autoreconfHook added because autoconf triggered it automatically and I didn't want to add every tool individually. 

> And was this tested at all, even if on master?

It was tested with one gtk application for each version and by disabling the bell on errors. With this PR we have some silence when pressing backspace in an empty input.

> I'm not entirely clear on what this lets you configure that you couldn't before?

Before the config file was read from the nix store path and /etc/gtk* was never read.



> (I already manage a few things like GTK theme settings in `/etc/gtk-3.0/settings.ini`, for example)

That didn't work at least for the bell on error setting.
