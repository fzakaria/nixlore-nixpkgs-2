From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fcitx5: autostart with xserver
Date: Thu, 17 Jun 2021 10:23:54 +0000
Message-ID: <125303.c863121614@nixpkgs.nixlore.dev>
In-Reply-To: <125303@nixpkgs.nixlore.dev>
References: <125303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125303#issuecomment-863121614
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Vonfry 
`fcitx5` already ships `etc/xdg/autostart/org.fcitx.Fcitx5.desktop`, which will be already started automatically in a desktop session. The user systemd service added in this PR tries to start the second fcitx daemon and collides dbus name with already running one, and result in a failure (which makes my systemd-user in a degraded state).

Is this service actually required?

For `kime`, which also ships `etc/xdg/autostart`, doesn't need another auto-start service at all.
https://github.com/Vonfry/nixpkgs/blob/195b26b95e2ae8a0c9ee7cb9c1e3d9faf6222d03/nixos/modules/i18n/input-method/kime.nix#L37-L47
