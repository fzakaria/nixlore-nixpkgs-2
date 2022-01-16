From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giara: 0.3 -> 1.0
Date: Sun, 16 Jan 2022 09:22:58 +0000
Message-ID: <155137.rc785412782@nixpkgs.nixlore.dev>
In-Reply-To: <155137.patch.a59d23e2b2ec@nixpkgs.nixlore.dev>
References: <155137@nixpkgs.nixlore.dev> <155137.patch.a59d23e2b2ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155137#discussion_r785412782
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/giara/default.nix b/pkgs/applications/networking/giara/default.nix
> @@ -6,17 +6,19 @@
>  , ninja
>  , python3
>  , wrapGAppsHook

Can you submit an upstream merge request to use `gtk4-update-icon-cache` in [`meson_post_install.py`](https://gitlab.gnome.org/World/giara/-/blob/8d4850bb545f8ad9e40a9c3d235356db8794c8b6/meson_post_install.py#L12) (or maybe drop the file and use [`gnome.post_install()`](https://github.com/mesonbuild/meson/blob/master/docs/markdown/Gnome-module.md#gnomepost_install) since they later bump their requirement for meson to 0.58.0), then use `wrapGAppsHook4` instead?
