From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-user-dirs is currently broken (Freedesktop, NixOS desktop)
Date: Fri, 17 Mar 2023 14:19:29 +0000
Message-ID: <221604.c1473916829@nixpkgs.nixlore.dev>
In-Reply-To: <221604@nixpkgs.nixlore.dev>
References: <221604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221604#issuecomment-1473916829
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, two stock files in **/run/current-system/sw/etc/xdg/** always override it

How did you determine that? Are you sure you do not have `~/.config/user-dirs.dirs` set by your desktop environment?

> * load /run/current-system/sw/etc/xdg early - just after /store/xxx-packages; load /etc/xdg always latest

I believe we determined in https://github.com/NixOS/nixpkgs/pull/67389, the first found config wins.

> * strip `xdg-user-dirs-0.18` of user-dirs.defaults if /etc/xdg/user-dirs.defaults is present to prevent overriding

That might require everyone to create `/etc/xdg/user-dirs.defaults` if they do not want all directories end up in their home directory.
