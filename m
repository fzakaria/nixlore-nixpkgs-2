From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: Support secret options
Date: Mon, 26 Jun 2023 08:33:20 +0000
Message-ID: <239713.rc1241824237@nixpkgs.nixlore.dev>
In-Reply-To: <239713.patch.a138d8e06f92@nixpkgs.nixlore.dev>
References: <239713@nixpkgs.nixlore.dev> <239713.patch.a138d8e06f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239713#discussion_r1241824237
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

```suggestion
        configFile = settingsFormat.generate "config.hjson" cfg.settings;
```
