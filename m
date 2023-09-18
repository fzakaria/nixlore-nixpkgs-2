From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Mon, 18 Sep 2023 15:17:25 +0000
Message-ID: <247766.rc1328887649@nixpkgs.nixlore.dev>
In-Reply-To: <247766.patch.d7a8877d9d68@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev> <247766.patch.d7a8877d9d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#discussion_r1328887649
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portal.nix b/nixos/modules/config/xdg/portal.nix
> @@ -72,20 +76,65 @@ in
> [...]
> +
> +        https://github.com/flatpak/xdg-desktop-portal/blob/main/doc/portals-conf.rst
> +
> +        If you simply want to keep the behaviour in < 1.17, which uses the first
> +        portal implementation found in lexicographical order, use the following:
> +
> +        xdg.portal.config.default = "*";
> +      '';

I honestly am not sure if this warning will be needed or a change log entry should be enough. Actually this should still respects `XDG_DATA_DIRS` if you don't set `xdg.portal.configPackages` and it only causes issues if no configs are even in `XDG_DATA_DIRS`.

I am fine to add `xdg.portal.config` or `xdg.portal.configPackages` at least for desktops listed in https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1722414980 though :thinking:
