From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_GPG_Agent_Pinentry_Gnome3_window_doesn=E2=80=99t_inherit_Ad?= =?utf-8?q?waita_Dark_theme_on_NixOS_20.09?=
Date: Tue, 15 Sep 2020 04:16:10 +0000
Message-ID: <98013.c692452734@nixpkgs.nixlore.dev>
In-Reply-To: <98013@nixpkgs.nixlore.dev>
References: <98013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98013#issuecomment-692452734
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lightdm is a special exception because it uses `clearenv` so `sessionVariables` (which uses pam) is the only option that can influence it https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/lightdm.nix#L287.

`environment.variables` is set from `set-environment` which is sourced into shell environments as early as possible https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/shells-environment.nix#L184
