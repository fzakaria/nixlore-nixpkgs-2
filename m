From: "Cogitri" <Cogitri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Enabling_GNOME=E2=80=99s_experimental_realtime-scheduling_u?= =?utf-8?q?nsets_LD=5FLIBRARY=5FPATH?=
Date: Sun, 12 Jul 2020 08:32:54 +0000
Message-ID: <90201.c657191508@nixpkgs.nixlore.dev>
In-Reply-To: <90201@nixpkgs.nixlore.dev>
References: <90201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90201#issuecomment-657191508
X-GitHub-Login: Cogitri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME Wayland doesn't use the environment variables defined in `/etc/profile`, because it isn't launched from a shell (like GNOME Xorg is). Environment variables for Wayland sessions should be defined in `/usr/share/gdm/env.d/`, see how Flatpak does this for an example: 
https://github.com/flatpak/flatpak/blob/master/env.d/flatpak.env.in
