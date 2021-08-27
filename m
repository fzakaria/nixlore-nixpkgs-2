From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting xdg.portal.gtkUsePortal=true causes a significant delay when starting a GNOME session
Date: Fri, 27 Aug 2021 13:16:44 +0000
Message-ID: <135898.c907195769@nixpkgs.nixlore.dev>
In-Reply-To: <135898@nixpkgs.nixlore.dev>
References: <135898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135898#issuecomment-907195769
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the OBS vs discord thing seems to be because discord is running in XWayland, using Xcomposite capture rather than the desktop portal (and does indeed only see other XWayland windows). Forcing OBS to run in XWayland with `QT_QPA_PLATFORM=xcb obs` confirms this.
