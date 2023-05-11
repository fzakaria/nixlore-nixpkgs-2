From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: move to python-modules
Date: Thu, 11 May 2023 09:09:44 +0000
Message-ID: <231252.rc1190873541@nixpkgs.nixlore.dev>
In-Reply-To: <231252.patch.f35a3d2dcc7d@nixpkgs.nixlore.dev>
References: <231252@nixpkgs.nixlore.dev> <231252.patch.f35a3d2dcc7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231252#discussion_r1190873541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34635,8 +34635,8 @@ with pkgs;
>  
>    qpdfview = libsForQt5.callPackage ../applications/office/qpdfview { };
>  
> -  qtile-unwrapped = callPackage ../applications/window-managers/qtile { };
> -  qtile = callPackage ../applications/window-managers/qtile/wrapper.nix { };
> +  qtile-unwrapped = python3.pkgs.qtile-unwrapped;

```suggestion
```
please add an alias to aliases.nix which points qtile-unwrapped to python3.pkgs.qtile
