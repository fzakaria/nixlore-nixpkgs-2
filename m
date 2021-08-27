From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/desktop-manager/none: add option to run XDG autostart files
Date: Fri, 27 Aug 2021 22:26:10 +0000
Message-ID: <127367.c907507227@nixpkgs.nixlore.dev>
In-Reply-To: <127367@nixpkgs.nixlore.dev>
References: <127367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127367#issuecomment-907507227
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this has issues with env variables, so you have to do `systemctl --user import-environment` manually, like i tried to start `xdg-user-dirs-update`, with custom default config, and it ignores it.
Also systemd doesn't seem to generate unit if it has `X-GNOME-Autostart-Phase=Initialization` `X-KDE-autostart-phase=1` so i had to remove those from the desktop entry.
