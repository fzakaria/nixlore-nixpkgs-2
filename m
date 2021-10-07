From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wakeonlan: switch to systemd.link and to nixos/networking
Date: Thu, 07 Oct 2021 14:36:41 +0000
Message-ID: <140779.rc724244793@nixpkgs.nixlore.dev>
In-Reply-To: <140779.rc723558965@nixpkgs.nixlore.dev>
References: <140779@nixpkgs.nixlore.dev> <140779.rc723558965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140779#discussion_r724244793
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -61,6 +61,10 @@ let
>            MACAddress = i.macAddress;
>          } // optionalAttrs (i.mtu != null) {
>            MTUBytes = toString i.mtu;
> +        } // optionalAttrs (i.wakeOnLan.enable == true) {
> +          NamePolicy = "kernel database onboard slot path";

I don't understand what this has to do with enabling wakeonlan. Is it really needed?
