From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: Allow overriding installed plug-ins
Date: Thu, 17 Mar 2022 03:39:19 +0000
Message-ID: <164531.rc828727438@nixpkgs.nixlore.dev>
In-Reply-To: <164531.patch.d2efc3ef7040@nixpkgs.nixlore.dev>
References: <164531@nixpkgs.nixlore.dev> <164531.patch.d2efc3ef7040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164531#discussion_r828727438
X-GitHub-Login: pennae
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

it might be helpful to add a defaultText listing the plugins added by default. if the docs say `Default: [ ]` we'd assume that no plugins would be loaded, which is not what's happening.
