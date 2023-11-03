From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayfx: Add swayfx-wrapped
Date: Fri, 03 Nov 2023 00:39:32 +0000
Message-ID: <234243.rc1380929969@nixpkgs.nixlore.dev>
In-Reply-To: <234243.patch.29f0a3a5afa4@nixpkgs.nixlore.dev>
References: <234243@nixpkgs.nixlore.dev> <234243.patch.29f0a3a5afa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234243#discussion_r1380929969
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31456,7 +31456,8 @@ with pkgs;
>  
>    swaycons = callPackage ../applications/window-managers/sway/swaycons.nix { };
>  
> -  swayfx = callPackage ../applications/window-managers/sway/fx.nix { };
> +  swayfx-unwrapped = callPackage ../applications/window-managers/sway/fx.nix { };
> +  swayfx = callPackage ../applications/window-managers/sway/wrapper.nix { sway-unwrapped=swayfx-unwrapped; };

```suggestion
  swayfx = callPackage ../applications/window-managers/sway/wrapper.nix { sway-unwrapped = swayfx-unwrapped; };
```
