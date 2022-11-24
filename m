From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadd-notification-center: 2022-04-20 -> 2022-11-07 and build from source
Date: Thu, 24 Nov 2022 12:24:46 +0000
Message-ID: <156621.rc1031453244@nixpkgs.nixlore.dev>
In-Reply-To: <156621.patch.c3853b4745ae@nixpkgs.nixlore.dev>
References: <156621@nixpkgs.nixlore.dev> <156621.patch.c3853b4745ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156621#discussion_r1031453244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28572,7 +28572,9 @@ with pkgs;
>  
>    linssid = libsForQt5.callPackage ../applications/networking/linssid { };
>  
> -  deadd-notification-center = callPackage ../applications/misc/deadd-notification-center { };
> +  deadd-notification-center
> +    = haskell.lib.compose.justStaticExecutables
> +        (haskellPackages.callPackage ../applications/misc/deadd-notification-center { });

```suggestion
  deadd-notification-center = haskell.lib.compose.justStaticExecutables (haskellPackages.callPackage ../applications/misc/deadd-notification-center { });
```
