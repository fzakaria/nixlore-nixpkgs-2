From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus-python not loading python-extension
Date: Sun, 22 Aug 2021 16:47:37 +0000
Message-ID: <126074.c903297168@nixpkgs.nixlore.dev>
In-Reply-To: <126074@nixpkgs.nixlore.dev>
References: <126074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126074#issuecomment-903297168
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idk how much help this is but have you tried looking at how `nautilus-python` is defined: https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/misc/nautilus-python/default.nix

I think that the following line specifically says that only extensions in `$out/lib/nautilus/extensions-3.0` are loaded.
`
PKG_CONFIG_LIBNAUTILUS_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/lib/nautilus/extensions-3.0";`
