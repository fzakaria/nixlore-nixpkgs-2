From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: use plasma5Packages everywhere for clarity
Date: Tue, 14 Nov 2023 15:27:43 +0000
Message-ID: <207722.rc1392782658@nixpkgs.nixlore.dev>
In-Reply-To: <207722.patch.3b73ab96a727@nixpkgs.nixlore.dev>
References: <207722@nixpkgs.nixlore.dev> <207722.patch.3b73ab96a727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207722#discussion_r1392782658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -402,15 +399,14 @@ in
> [...]
>        # Default to be `plasma` (X11) instead of `plasmawayland`, since plasma wayland currently has
>        # many tiny bugs.
>        # See: https://github.com/NixOS/nixpkgs/issues/143272
>        services.xserver.displayManager.defaultSession = mkDefault "plasma";
>  
>        environment.systemPackages =
> -        with libsForQt5;
> -        with plasma5; with kdeGear; with kdeFrameworks;

Especially this line is a nightmare and makes constructing overlays for specific packages almost impossible. After this change my overlays actually worked and I knew what I was doing.
