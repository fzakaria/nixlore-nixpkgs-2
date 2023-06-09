From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchance: Fix issues with qt not being patched
Date: Fri, 09 Jun 2023 03:39:42 +0000
Message-ID: <236767.rc1223805443@nixpkgs.nixlore.dev>
In-Reply-To: <236767.patch.4fa859c5f1e5@nixpkgs.nixlore.dev>
References: <236767@nixpkgs.nixlore.dev> <236767.patch.4fa859c5f1e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236767#discussion_r1223805443
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11200,9 +11200,7 @@ with pkgs;
>  
>    patchage = callPackage ../applications/audio/patchage { };
>  
> -  patchance = python3Packages.callPackage ../applications/audio/patchance {
> -    inherit (qt5) qttools;
> -  };
> +  patchance = python3Packages.callPackage ../applications/audio/patchance { };

```suggestion
  patchance = python3Packages.callPackage ../applications/audio/patchance {
    inherit (qt5) qttools wrapQtAppsHook;
  };
```
I think it is a good idea to add `wrapQtAppsHook` here.
