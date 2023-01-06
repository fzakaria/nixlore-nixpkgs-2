From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus : Extensions broken ?
Date: Fri, 06 Jan 2023 07:38:47 +0000
Message-ID: <168651.c1373275164@nixpkgs.nixlore.dev>
In-Reply-To: <168651@nixpkgs.nixlore.dev>
References: <168651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168651#issuecomment-1373275164
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We rely on GNOME NixOS module [setting  `NAUTILUS_EXTENSION_DIR` environment variable](https://github.com/NixOS/nixpkgs/blob/c06feeea2fac68b1b146aebe3e564ad6f3d0e524/nixos/modules/services/x11/desktop-managers/gnome.nix#L523) for Nautilus to be find `nautilus-python`. That means `nautilus-python` needs to be installed via `environment.systemPackages`.

`nautilus-python` then needs its extensions to be available on `XDG_DATA_DIRS` path (in `nautilus-python/extensions` subdirectory). And it might fail if the extension depends on anything other than Nautilus and its dependencies.

If you do not use GNOME, you may need to ensure the path is linked to system when installed through `environment.systemPackages` with:

https://github.com/NixOS/nixpkgs/blob/c06feeea2fac68b1b146aebe3e564ad6f3d0e524/nixos/modules/services/x11/desktop-managers/gnome.nix#L528-L530


Also note that mat2 Nautilus extension does not support the current Nautilus version, see https://0xacab.org/jvoisin/mat2/-/issues/176.
