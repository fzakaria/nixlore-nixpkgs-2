From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcolor3 not working on wayland
Date: Mon, 13 Jun 2022 12:25:11 +0000
Message-ID: <146670.c1153850616@nixpkgs.nixlore.dev>
In-Reply-To: <146670@nixpkgs.nixlore.dev>
References: <146670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146670#issuecomment-1153850616
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it just now and it worked out of the box for me. I am using sway with xdg-portal, xdg-portal-gtk, and xdg-desktop-portal-wlr. I have these two variables, which are imported to the user systemd daemon:

```bash
# https://github.com/emersion/xdg-desktop-portal-wlr/issues/20
export XDG_CURRENT_DESKTOP=sway
# https://github.com/emersion/xdg-desktop-portal-wlr/pull/11
export XDG_SESSION_TYPE=wayland

systemctl --user import-environment XDG_CURRENT_DESKTOP XDG_SESSION_TYPE # And other variables...
systemctl --user start sway-session.target # Eventually starts xdg-desktop-portal*
```

I agreed the setup is way too manual for NixOS, but I'm not sure about the right way to go about it
