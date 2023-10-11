From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: fix build packages
Date: Wed, 11 Oct 2023 21:54:40 +0000
Message-ID: <258812.rc1355822677@nixpkgs.nixlore.dev>
In-Reply-To: <258812.rc1344826505@nixpkgs.nixlore.dev>
References: <258812@nixpkgs.nixlore.dev> <258812.rc1344826505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258812#discussion_r1355822677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
> @@ -42,6 +42,7 @@ with lib;
>          gst-plugins-base = super.gst_all_1.gst-plugins-base.override { enableWayland = false; enableX11 = false; };
>          gst-plugins-good = super.gst_all_1.gst-plugins-good.override { enableX11 = false; };
>        };
> +      gtk3 = super.gtk3.override { x11Support = false; waylandSupport = false; };

if we remove ffado from pipewire, then we don't need it the gtk3 overwrite here. Also this probably hides usages of gtk3 in the future. I think we should remove this line again.
