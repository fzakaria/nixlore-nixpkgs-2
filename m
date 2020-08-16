From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin 10.5.5 -> 10.6.0
Date: Sun, 16 Aug 2020 14:09:58 +0000
Message-ID: <93654.rc471117518@nixpkgs.nixlore.dev>
In-Reply-To: <93654.patch.ce9f0c42f9b0@nixpkgs.nixlore.dev>
References: <93654@nixpkgs.nixlore.dev> <93654.patch.ce9f0c42f9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93654#discussion_r471117518
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -35,11 +43,16 @@ in
> [...]
>          CacheDirectory = "jellyfin";
> -        ExecStart = "${pkgs.jellyfin}/bin/jellyfin --datadir '/var/lib/${StateDirectory}' --cachedir '/var/cache/${CacheDirectory}'";
> +        ExecStart = "${cfg.package}/bin/jellyfin --datadir '/var/lib/${StateDirectory}' --cachedir '/var/cache/${CacheDirectory}'";
>          Restart = "on-failure";
>        };
>      };
>  
> +    package = mkDefault (

```suggestion
    services.jellyfin.package = mkDefault (
```
