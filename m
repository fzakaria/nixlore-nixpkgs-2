From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus-python not loading python-extension
Date: Sat, 29 Jan 2022 13:57:01 +0000
Message-ID: <126074.c1024916629@nixpkgs.nixlore.dev>
In-Reply-To: <126074@nixpkgs.nixlore.dev>
References: <126074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126074#issuecomment-1024916629
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nautilus-python` did not work properly before https://github.com/NixOS/nixpkgs/pull/142824.

----

We rely on GNOME NixOS module [setting  `NAUTILUS_EXTENSION_DIR` environment variable](https://github.com/NixOS/nixpkgs/blob/bc97152537801d20561749f5cfa033de4632d80e/nixos/modules/services/x11/desktop-managers/gnome.nix#L556) for Nautilus to be find `nautilus-python`. That means `nautilus-python` needs to be installed via `environment.systemPackages`.

`nautilus-python` then needs its extensions to be available on `XDG_DATA_DIRS` path (in `nautilus-python/extensions` subdirectory). And it might fail if the extension depends on anything other than Nautilus and its dependencies.
