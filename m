From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_adwaita-qt:_dark_theme_for_Qt_applications_doesn=E2=80=99t_?= =?utf-8?q?work_on_NixOS_20.09?=
Date: Mon, 02 Nov 2020 22:36:55 +0000
Message-ID: <98009.c720763848@nixpkgs.nixlore.dev>
In-Reply-To: <98009@nixpkgs.nixlore.dev>
References: <98009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98009#issuecomment-720763848
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar It doesn’t seem it fixes anything for me.

The command I used to run `vlc` to test it:
``` sh
nix-shell -E 'let pkgs=import (fetchTarball {url="https://github.com/NixOS/nixpkgs/archive/54f7498601dcfc884c42a6d29f15475e6e1a802b.tar.gz";}) {}; in pkgs.mkShell {buildInputs = [pkgs.vlc];}' --run vlc
```
```
VLC media player 3.0.11.1 Vetinari (revision 3.0.11.1-0-g52483f3ca2)
[0000000000fba610] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
QApplication: invalid style override 'adwaita-dark' passed, ignoring it.
	Available styles: Windows, Fusion
[0000000001047380] main playlist: playlist is empty
QObject::~QObject: Timers cannot be stopped from another thread
```
*See https://github.com/NixOS/nixpkgs/commit/54f7498601dcfc884c42a6d29f15475e6e1a802b*
