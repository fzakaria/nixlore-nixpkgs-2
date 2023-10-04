From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: fix build packages
Date: Wed, 04 Oct 2023 08:12:37 +0000
Message-ID: <258812.rc1345386830@nixpkgs.nixlore.dev>
In-Reply-To: <258812.rc1344826505@nixpkgs.nixlore.dev>
References: <258812@nixpkgs.nixlore.dev> <258812.rc1344826505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258812#discussion_r1345386830
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
> @@ -42,6 +42,7 @@ with lib;
>          gst-plugins-base = super.gst_all_1.gst-plugins-base.override { enableWayland = false; enableX11 = false; };
>          gst-plugins-good = super.gst_all_1.gst-plugins-good.override { enableX11 = false; };
>        };
> +      gtk3 = super.gtk3.override { x11Support = false; waylandSupport = false; };

I couldn't build the qemu package. Dependency chain - qemu -> pipewire -> ffado -> ... -> gtk3.
