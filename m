From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: add declarative profiles
Date: Tue, 12 Sep 2023 22:11:30 +0000
Message-ID: <254647.rc1323653054@nixpkgs.nixlore.dev>
In-Reply-To: <254647.rc1323593183@nixpkgs.nixlore.dev>
References: <254647@nixpkgs.nixlore.dev> <254647.rc1323593183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254647#discussion_r1323653054
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -492,6 +539,30 @@ in {
> [...]
> +        '') (lib.mapAttrsToList (n: v: { inherit n v; }) cfg.profiles)
> +      + ''
> +        if systemctl is-active --quiet NetworkManager; then
> +          ${pkgs.networkmanager}/bin/nmcli connection reload
> +        fi
> +      '';
> +      serviceConfig = {
> +        EnvironmentFile = cfg.environmentFiles;

I'll give this a look, never heard of LoadCreds :see_no_evil: sounds interesting, I'll add it if it doesn't add too much complexity.
