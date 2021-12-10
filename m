From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Fri, 10 Dec 2021 01:19:33 +0000
Message-ID: <148541.rc766273893@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc762494268@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc762494268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r766273893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1247,6 +1247,7 @@ with pkgs;
>    aptly = callPackage ../tools/misc/aptly { };
>  
>    ArchiSteamFarm = callPackage ../applications/misc/ArchiSteamFarm { };
> +  ASF-ui = callPackage ../applications/misc/ArchiSteamFarm/web-ui { };

ahh, if it is a totally separate package then passthru should be used.

```nix
passthru.ui = callPackage ./web-ui { }
```
