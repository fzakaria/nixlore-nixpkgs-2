From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 41 starts in X11 by default
Date: Wed, 27 Oct 2021 08:57:57 +0000
Message-ID: <142882.c952693291@nixpkgs.nixlore.dev>
In-Reply-To: <142882@nixpkgs.nixlore.dev>
References: <142882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142882#issuecomment-952693291
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XWayland is [launched by mutter](https://gitlab.gnome.org/GNOME/mutter/-/blob/774d7b46a8305ac5adc2b3eb158cd85fa137ba81/src/wayland/meta-xwayland.c#L1010-1048) so that probably is not tied to GDM. GDM does [some detection](https://gitlab.gnome.org/GNOME/gdm/-/blob/358825d4cf08c7e28d7c8364325a6a68649522de/daemon/gdm-local-display-factory.c#L236-261) but that only affects the session selection IIRC.

`programs.sway` already enables the session packages so I would expect GDM to pick it up. Unless I misremember, it worked when I tested it a long while back:

https://github.com/NixOS/nixpkgs/blob/5f917bc2750d5a2474f817c3c8ef81997d4dd108/nixos/modules/programs/sway.nix#L139-L140
