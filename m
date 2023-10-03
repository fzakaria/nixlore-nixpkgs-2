From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: fix build packages
Date: Tue, 03 Oct 2023 22:40:17 +0000
Message-ID: <258812.rc1344826505@nixpkgs.nixlore.dev>
In-Reply-To: <258812.patch.2e14d8ba72b0@nixpkgs.nixlore.dev>
References: <258812@nixpkgs.nixlore.dev> <258812.patch.2e14d8ba72b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258812#discussion_r1344826505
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

gtk3 is one of the dependencies we try to avoid and remove in many other packages in this list. What was your motivation to add this? We should probably remove the dependency from the package itself instead. Or in addition to this.
