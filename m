From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: add declarative profiles
Date: Tue, 12 Sep 2023 21:32:21 +0000
Message-ID: <254647.rc1323601475@nixpkgs.nixlore.dev>
In-Reply-To: <254647.rc1323585096@nixpkgs.nixlore.dev>
References: <254647@nixpkgs.nixlore.dev> <254647.rc1323585096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254647#discussion_r1323601475
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -379,6 +380,52 @@ in {
> [...]
> +                dns-search = "";
> +                method = "auto";
> +              };
> +            };
> +          };
> +          description = lib.mdDoc ''
> +            declaratively define NetworkManager profiles.
> +          '';

Also you should explain that this will only create the profiles in memory and never delete them.

Question: What happens when the user changes a profile manually after it got created with ensureProfiles? Will the profile and the change get persisted? Will the next nixos-rebuild overwrite the change? Is the profile read only? If its readonly do networkmanager clients have an acceptable UI for that?
