From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sat, 19 Feb 2022 17:36:26 +0000
Message-ID: <160923.c1046068640@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1046068640
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[xdg-utils detects `$XDG_RUNTIME_DIR/flatpak-info`](https://github.com/freedesktop/xdg-utils/blob/d11b33ec7f24cfb1546f6b459611d440013bdc72/scripts/xdg-utils-common.in#L361-L363) existing and [uses `xdg-desktop-portal`](https://github.com/freedesktop/xdg-utils/blob/1a58bc28f6844898532daf9ee1bf6da7764955a9/scripts/xdg-open.in#L250). This implementation is incomplete and will only handle URLs but hopefully it wouldn't be too hard to get local file support added upstream [like in the script I linked](https://github.com/LunNova/nixos-configs/blob/b6688e198ed915be798073436eef7398ce89b410/packages/xdg-open-with-portal/default.nix).

I'm not sure if making `xdg-open` think it's in a flatpak in general is safe or if it'd be better to get a more nix-specific toggle added.
