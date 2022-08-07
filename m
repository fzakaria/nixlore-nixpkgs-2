From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: wait for network to be up when wifi provider is enabled
Date: Sun, 07 Aug 2022 20:05:00 +0000
Message-ID: <185301.rc939716246@nixpkgs.nixlore.dev>
In-Reply-To: <185301.patch.ee0b8a7eaa96@nixpkgs.nixlore.dev>
References: <185301@nixpkgs.nixlore.dev> <185301.patch.ee0b8a7eaa96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185301#discussion_r939716246
X-GitHub-Login: winterqt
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

Wouldn't just `network-online.target` suffice here?
