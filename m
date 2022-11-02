From: "raindev" <raindev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: disallow relative paths
Date: Wed, 02 Nov 2022 08:58:30 +0000
Message-ID: <199077.rc1011391494@nixpkgs.nixlore.dev>
In-Reply-To: <199077.patch.585cf5de84f1@nixpkgs.nixlore.dev>
References: <199077@nixpkgs.nixlore.dev> <199077.patch.585cf5de84f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199077#discussion_r1011391494
X-GitHub-Login: raindev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -213,7 +213,7 @@ in {
>  
>              path = mkOption {
>                type = types.str;
> -              default = name;
> +              default = "~/${name}";

I wonder if the folders should rather be placed in `services.syncthing.dataDir`? From the description, I'm surprised it's not already the case:

> The path where synchronised directories will exist.
