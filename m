From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: Support secret options
Date: Tue, 27 Jun 2023 00:54:26 +0000
Message-ID: <239713.rc1243002549@nixpkgs.nixlore.dev>
In-Reply-To: <239713.rc1241832432@nixpkgs.nixlore.dev>
References: <239713@nixpkgs.nixlore.dev> <239713.rc1241832432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239713#discussion_r1243002549
X-GitHub-Login: Deric-W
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

I think the default `RuntimeDirectoryMode=0755` is fine since it protects the directory from being modified by other users.
Reading the directory is no problem since the config is only readable by the service, I created tests to ensure that.
