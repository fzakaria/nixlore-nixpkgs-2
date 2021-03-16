From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Tue, 16 Mar 2021 16:42:01 +0000
Message-ID: <100057.c800425470@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-800425470
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on my PC. It almost works but still have some critical issues for daily use.
- ~~**Task Manager/Taskbar failed to list windows opened**. It shows nothing but pinned buttons. I can only switch between windows by `Alt-Tab`. Other components/widgets work fine.~~ Fixed by #116549
- **Input method doesn't work.** 
- `services.xserver.dpi` is ignored. Not sure if this is intended. Is there any replacement option for wayland?
- ~~Some KDE settings are lost and reset to the default, including mouse speed, animation speed and all shortcuts.~~ Fixed by #116549
- ~~Screenshot (Spectacle) doesn't work. Printed `Error: Could not take a screenshot`. Here's the console log. Not sure if it's an issue of spectacle or plasma.~~ Fixed by #116549
```
Error calling KWin DBus interface: "org.kde.kwin.Screenshot.Error.NoAuthorized" "The process is not authorized to take a screenshot"
QPixmap::scaled: Pixmap is a null pixmap
qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
```
