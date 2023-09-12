From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: add declarative profiles
Date: Tue, 12 Sep 2023 21:21:53 +0000
Message-ID: <254647.rc1323593183@nixpkgs.nixlore.dev>
In-Reply-To: <254647.patch.a316aa58d9cd@nixpkgs.nixlore.dev>
References: <254647@nixpkgs.nixlore.dev> <254647.patch.a316aa58d9cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254647#discussion_r1323593183
X-GitHub-Login: maralorn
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

In theory you could instead use the systemd LoadCreds functionality and then maybe don’t load the secrets into the environment for the whole unit but just for envsubst. From my understanding that would be current best-practice.
In practice though this unit is very lightweight (thus little code to compromise the environment) and you are writing the secrets to a root readable position anyways … So this suggestion is probably overkill.
