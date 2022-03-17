From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: Allow overriding installed plug-ins
Date: Thu, 17 Mar 2022 12:56:51 +0000
Message-ID: <164531.rc829086101@nixpkgs.nixlore.dev>
In-Reply-To: <164531.rc828727438@nixpkgs.nixlore.dev>
References: <164531@nixpkgs.nixlore.dev> <164531.rc828727438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164531#discussion_r829086101
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -227,13 +224,28 @@ in {
> [...]
> +                  ''
> +                    Package ‘${p.name}’, is not a NetworkManager plug-in.
> +                    Those need to have a ‘networkManagerPlugin’ attribute.
> +                  '';
> +            };
> +          in
> +          types.listOf networkManagerPluginPackage;
>          default = [ ];

This whole thing looks really off to me. Why have an option with no default if it effectively has one? If there is a default value, then shouldn't it be set at the option declaration location and not somewhere else?
