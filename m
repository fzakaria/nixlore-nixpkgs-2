From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: add declarative profiles
Date: Tue, 12 Sep 2023 22:46:29 +0000
Message-ID: <254647.rc1323683648@nixpkgs.nixlore.dev>
In-Reply-To: <254647.rc1323585096@nixpkgs.nixlore.dev>
References: <254647@nixpkgs.nixlore.dev> <254647.rc1323585096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254647#discussion_r1323683648
X-GitHub-Login: Janik-Haag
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

> It will persist the profile in another dir,

no it will move the file. So at first there is only one profile with this name because the file was moved, there will be two as soon as the systemd unit runs again because it also creates on in the temp storage again.

> Does then the persistent profile take precedence over the one created in this profile or the other way around?

Nor it just show you two profiles with the same name.

> Either way, I see the danger of very confused users because they can make changes that will have no effect. I think the documentation of this option should warn about that case.

Yup I'll add that.
