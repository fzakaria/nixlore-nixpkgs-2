From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: wait for network to be up when wifi provider is enabled
Date: Wed, 10 Aug 2022 03:52:58 +0000
Message-ID: <185301.rc941991588@nixpkgs.nixlore.dev>
In-Reply-To: <185301.rc939716246@nixpkgs.nixlore.dev>
References: <185301@nixpkgs.nixlore.dev> <185301.rc939716246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185301#discussion_r941991588
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -216,6 +216,11 @@ in
>          # we can't be part of a system service, and the agent should
>          # be okay with the main service coming and going
>          wantedBy = [ "default.target" ];
> +        after = lib.optionals cfg.enableWifi [
> +          "NetworkManager-wait-online.service"
> +          "network.target"
> +          "systemd-networkd-wait-online.service"
> +        ];

Indeed :)
