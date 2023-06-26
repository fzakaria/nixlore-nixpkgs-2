From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: Support secret options
Date: Mon, 26 Jun 2023 08:40:13 +0000
Message-ID: <239713.rc1241832432@nixpkgs.nixlore.dev>
In-Reply-To: <239713.patch.a138d8e06f92@nixpkgs.nixlore.dev>
References: <239713@nixpkgs.nixlore.dev> <239713.patch.a138d8e06f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239713#discussion_r1241832432
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -197,11 +202,14 @@ in
>          }
>        ];
>  
> -      systemd.services.lemmy = {
> +      systemd.services.lemmy = let
> +        configFile = "${settingsFormat.generate "config.hjson" cfg.settings}";
> +        mergedConfig = "/tmp/lemmy-config.hjson";

This is OK, but I think using runtime directory to store the merged config is better because it allows users with enough privilege, such as root, to check the content of that file.

To use runtime directory, `RuntimeDirectory` and `RuntimeDirectoryMode` needs to be set.  Check the [dendrite][dendrite] module for an example.

[dendrite]: https://github.com/NixOS/nixpkgs/blob/1c9db9710cb23d60570ad4d7ab829c2d34403de3/nixos/modules/services/matrix/dendrite.nix#L296
