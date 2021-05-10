From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Mon, 10 May 2021 12:33:39 +0000
Message-ID: <91218.c836641971@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-836641971
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest unstable nixos channel with:

```
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-wlr ];
  xdg.portal.gtkUsePortal = true;
```

.zlogin:
```
if [ "$(tty)" = "/dev/tty1" ]; then
    export MOZ_ENABLE_WAYLAND=1
    export WLR_DRM_NO_MODIFIERS=1
    export XDG_CURRENT_DESKTOP=sway
    export XDG_SESSION_TYPE=wayland
    exec sway 2> /tmp/sway.debug.log
fi
```

```
systemctl --user restart xdg-desktop-portal-wlr.service
Job for xdg-desktop-portal-wlr.service failed because the control process exited with error code.
See "systemctl --user status xdg-desktop-portal-wlr.service" and "journalctl --user -xe" for details.
```

```
journalctl --user -xe
Mai 10 14:32:12 ida systemd[1215]: Starting Portal service (wlroots implementation)...
░░ Subject: Unit UNIT has begun start-up
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ Unit UNIT has begun starting up.
Mai 10 14:32:12 ida xdg-desktop-portal-wlr[12204]: 2021/05/10 14:32:12 [ERROR] - wayland: failed to connect to display
Mai 10 14:32:12 ida systemd[1215]: xdg-desktop-portal-wlr.service: Main process exited, code=exited, status=1/FAILURE
Mai 10 14:32:12 ida systemd[1215]: xdg-desktop-portal-wlr.service: Failed with result 'exit-code'.
Mai 10 14:32:12 ida systemd[1215]: Failed to start Portal service (wlroots implementation).
░░ Subject: Unit UNIT has failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ Unit UNIT has failed.
░░
░░ The result is RESULT.
```
