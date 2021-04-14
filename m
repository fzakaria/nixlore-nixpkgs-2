From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway (1.6) / wlroots (0.13.0) broke screen sharing and gnome3 pinentry popups
Date: Wed, 14 Apr 2021 19:04:05 +0000
Message-ID: <119445.c819760926@nixpkgs.nixlore.dev>
In-Reply-To: <119445@nixpkgs.nixlore.dev>
References: <119445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119445#issuecomment-819760926
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xdg-desktop-portal-wlr.service` fails to start for me on nixos-unstable; presumably this is why screen sharing doesn't work. This appears in `journalctl`:

```
Apr 14 20:02:20 girafarig systemd[1244]: Starting Portal service (wlroots implementation)...
Apr 14 20:02:20 girafarig xdg-desktop-portal-wlr[1363]: 2021/04/14 20:02:20 [ERROR] - wayland: failed to connect to display
Apr 14 20:02:20 girafarig systemd[1244]: xdg-desktop-portal-wlr.service: Main process exited, code=exited, status=1/FAILURE
Apr 14 20:02:20 girafarig systemd[1244]: xdg-desktop-portal-wlr.service: Failed with result 'exit-code'.
Apr 14 20:02:20 girafarig systemd[1244]: Failed to start Portal service (wlroots implementation).
```
