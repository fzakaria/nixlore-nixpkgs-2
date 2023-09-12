From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: add declarative profiles
Date: Tue, 12 Sep 2023 22:30:27 +0000
Message-ID: <254647.rc1323670755@nixpkgs.nixlore.dev>
In-Reply-To: <254647.rc1323585096@nixpkgs.nixlore.dev>
References: <254647@nixpkgs.nixlore.dev> <254647.rc1323585096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254647#discussion_r1323670755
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

Ah, I was not thinking about what happens if someone manually edits the /run files. I meant the nmtui edit.
It will persist the profile in another dir, okay. Does then the persistent profile take precedence over the one created in this profile or the other way around? Either way, I see the danger of very confused users because they can make changes that will have no effect. I think the documentation of this option should warn about that case.
