From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_adwaita-qt:_dark_theme_for_Qt_applications_doesn=E2=80=99t_?= =?utf-8?q?work_on_NixOS_20.09?=
Date: Thu, 17 Sep 2020 15:34:40 +0000
Message-ID: <98009.c694316645@nixpkgs.nixlore.dev>
In-Reply-To: <98009@nixpkgs.nixlore.dev>
References: <98009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98009#issuecomment-694316645
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel 

> Why do you need to set `QT_STYLE_OVERRIDE` at all? The QPA plugin (`qgtk3` in this case) is supposed to use the current theme. `QT_STYLE_OVERRIDE` shouldn't be set to the GTK theme name anyway; that's used to force a particular _built-in_ Qt style.

AFAIK both builtin qgtk3 and external qgnomeplatform don't read theme name from gtk configs. Though, qgnomeplatform is able to read theme name from dconf database. So that's why.

qt5.nix module passes gtk theme name via `QT_STYLE_OVERRIDE` too https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/qt5.nix#L99 and that worked well for Qt 5.14
