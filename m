From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Mon, 28 Mar 2022 23:21:10 +0000
Message-ID: <160343.rc836929023@nixpkgs.nixlore.dev>
In-Reply-To: <160343.patch.7addb1c0ec25@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev> <160343.patch.7addb1c0ec25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#discussion_r836929023
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -547,7 +496,6 @@ in
>        programs.file-roller.enable = notExcluded pkgs.gnome.file-roller;
>        programs.geary.enable = notExcluded pkgs.gnome.geary;
>        programs.gnome-disks.enable = notExcluded pkgs.gnome.gnome-disk-utility;
> -      programs.gnome-terminal.enable = notExcluded pkgs.gnome.gnome-terminal;

This has the side effect of disabling `programs.bash.vteIntegration` and `programs.zsh.vteIntegration`, which should ideally still be enabled for gnome-console.

#166156
