From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Sun, 20 Feb 2022 00:37:25 +0000
Message-ID: <160972.c1046132713@nixpkgs.nixlore.dev>
In-Reply-To: <160972@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#issuecomment-1046132713
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't evaluate because you haven't added the basu dependency.

Really?  It evaluates for me against `master` and builds against 21.11.  I'm trying a full build now against `master` but that's like 50 derivations, will take a few hours.

What error message did you get?

> (Do we even have a package?)

No, that's just sway's goofy way of saying "I don't want a session-bus".  Check meson_options.txt, there isn't a "none" option.  The way you write "none" is "basu" (edit: and also tray=false).  I don't think it makes any sense either, but I found it on some mailing list somewhere and it definitely works; I've been running this on all my machines (laptop, two workstations) for two months now.
 
> But either way, I think systemd will still be linked by dependencies?

It definitely isn't linked by dependencies on my system.  But I am not done upstreaming patches.  Please be patient.

The fact that I was able to pull this off with so little effort was what sold me on nix.
