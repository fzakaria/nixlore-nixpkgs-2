From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Thu, 31 Aug 2023 12:12:07 +0000
Message-ID: <238392.rc1311535354@nixpkgs.nixlore.dev>
In-Reply-To: <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev> <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#discussion_r1311535354
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/wrapper.nix b/pkgs/games/xash3d/wrapper.nix
> @@ -0,0 +1,59 @@
> [...]
> +, makeDesktopItem
> +, symlinkJoin
> +, hlsdk
> +, xash3d-unwrapped
> +, name # codename, normally matches gamedir
> +, fullname # the human readable name (e.g. "Half-Life: Opposing Force")
> +, gamedir ? name # the name of the directory containing game data (e.g. "gearbox")
> +, basedir ? "$HOME/.local/share/xash3d"

Should probably handle `XDG_DATA_HOME`, see https://github.com/vs49688/nix-repo/blob/8987b66fe2bb61a77955986826b9cd0c37f2b96c/pkgs/xash3d-fwgs/launch.sh#L21C1-L31C1

```bash
if [[ -z "$XDG_DATA_HOME" ]]; then
    export XDG_DATA_HOME="$HOME/.local/share"
fi

if [[ -z "$XASH3D_BASEDIR" ]]; then
    export XASH3D_BASEDIR="$XDG_DATA_HOME/xash3d-fwgs/"
fi
```
