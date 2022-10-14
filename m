From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/portals: point $XDG_DESKTOP_PORTAL_DIR at the current system
Date: Fri, 14 Oct 2022 21:35:30 +0000
Message-ID: <186857.c1279492147@nixpkgs.nixlore.dev>
In-Reply-To: <186857@nixpkgs.nixlore.dev>
References: <186857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186857#issuecomment-1279492147
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I integrated @kira-bruneau's feedback. However, it does not seem like the portal services are getting restarted, despite restartIfChanged. Is there something else you need to set for user services for the activation script to restart them?

Oh weird, I would've thought `restartIfChanged` is all you'd need based on the docs (I haven't tried using it before). I'll take some time to try to debug this.

> Ah, problem is not that the xdg-desktop-portal service isn't being restarted, it's that the individual portals' services aren't started or stopped.

Oh they're not? I would've assumed that adding/removing those packages would've started/stopped the services. I definitely don't know enough about how NixOS manages it's services though. We'd still want to restart `xdg-desktop-portal` anyway since it needs to register the portals by what's set in `XDG_DESKTOP_PORTAL_DIR`. Strange that it doesn't work :confused:
