From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: accept DataFolder option
Date: Fri, 17 Nov 2023 04:48:52 +0000
Message-ID: <255707.rc1396701982@nixpkgs.nixlore.dev>
In-Reply-To: <255707.patch.7d9e3e510b17@nixpkgs.nixlore.dev>
References: <255707@nixpkgs.nixlore.dev> <255707.patch.7d9e3e510b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255707#discussion_r1396701982
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -46,6 +46,7 @@ in {
>          RuntimeDirectory = "navidrome";
>          RootDirectory = "/run/navidrome";
>          ReadWritePaths = "";
> +        BindPaths = [] ++ lib.optional (cfg.settings ? DataFolder) cfg.settings.DataFolder;

```suggestion
        BindPaths = lib.optional (cfg.settings ? DataFolder) cfg.settings.DataFolder;
```
