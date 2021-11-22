From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yambar: build with dual support, both wayland and x11
Date: Mon, 22 Nov 2021 18:58:11 +0000
Message-ID: <146568.rc754555360@nixpkgs.nixlore.dev>
In-Reply-To: <146568.patch.998becc54020@nixpkgs.nixlore.dev>
References: <146568@nixpkgs.nixlore.dev> <146568.patch.998becc54020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146568#discussion_r754555360
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26985,9 +26985,7 @@ with pkgs;
>      i3GapsSupport = false;
>    };
>  
> -  yambar = callPackage ../applications/misc/yambar { };
> -
> -  yambar-wayland = callPackage ../applications/misc/yambar { waylandSupport = true; };
> +  yambar = callPackage ../applications/misc/yambar { x11Support = true; waylandSupport = true; };

```suggestion
  yambar = callPackage ../applications/misc/yambar { };
```
not needed since the defaults are set to true in default.nix
```
, waylandSupport ? true
# Xorg backend
, x11Support ? true
```
