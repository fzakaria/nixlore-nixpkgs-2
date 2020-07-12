From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Enabling_GNOME=E2=80=99s_experimental_realtime-scheduling_u?= =?utf-8?q?nsets_LD=5FLIBRARY=5FPATH?=
Date: Sun, 12 Jul 2020 15:45:00 +0000
Message-ID: <90201.c657239603@nixpkgs.nixlore.dev>
In-Reply-To: <90201@nixpkgs.nixlore.dev>
References: <90201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90201#issuecomment-657239603
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's worth trying to comment out these lines, that helped with [another problem] for some strange reason](https://github.com/NixOS/nixpkgs/issues/86730#issuecomment-657237827) ([follow these directions to build the system from a git repo](https://nixos.wiki/wiki/Cheatsheet#Build_nixos_from_nixpkgs_repo):
https://github.com/NixOS/nixpkgs/blob/83182f4936e848848428559ace9ab2b627350998/nixos/modules/services/x11/desktop-managers/gnome3.nix#L299-L310

@Cogitri while display managers doesn't setup the environment for the wayland sessions they launch, gnome-shell (through gnome-session) on wayland runs a login shell (using the user's `$SHELL`) on startup. On NixOS is the primary way the environment is setup on gnome wayland.

In that vein it's worth mentioning the login shell might do different things than the X11 setup (which mostly just sources `/etc/profile`). Eg. if you're a ZSH user on Wayland the setup will include `~/.zshrc` etc.
