From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpd: init at 1.2.2
Date: Sat, 11 Jun 2022 12:59:03 +0000
Message-ID: <171304.rc895023989@nixpkgs.nixlore.dev>
In-Reply-To: <171304.patch.62188e8b0fb7@nixpkgs.nixlore.dev>
References: <171304@nixpkgs.nixlore.dev> <171304.patch.62188e8b0fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171304#discussion_r895023989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33959,6 +33959,9 @@ with pkgs;
>  
>    keynav = callPackage ../tools/X11/keynav { };
>  
> +  warpd = callPackage ../applications/accessibility/warpd { };
> +  warpd-wayland = callPackage ../applications/accessibility/warpd { waylandBuild = true; };

```suggestion
  warpd = callPackage ../applications/accessibility/warpd {
    darwin.apple_sdk.frameworks; [ ApplicationServices Cocoa ]
  };

  warpd-wayland = warpd.override { waylandBuild = true; };
```
