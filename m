From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Plasma 5.26.0, KDE Frameworks 5.99
Date: Sun, 25 Sep 2022 14:16:45 +0000
Message-ID: <191357.rc979413072@nixpkgs.nixlore.dev>
In-Reply-To: <191357.patch.37a64594bde3@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev> <191357.patch.37a64594bde3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357#discussion_r979413072
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -595,5 +603,23 @@ in
> [...]
>        services.xserver.displayManager.sessionPackages = [ pkgs.libsForQt5.plasma5.plasma-mobile ];
>      })
> +
> +    # Plasma Bigscreen
> +    (mkIf cfg.bigscreen.enable {
> +      environment.systemPackages =
> +        with libsForQt5;
> +        with plasma5; with kdeApplications; with kdeFrameworks;

What of this with is actually required? Please try to remove all unused with.
