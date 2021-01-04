From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imv: 4.1.0 -> 4.2.0
Date: Mon, 04 Jan 2021 14:32:17 +0000
Message-ID: <108309.rc551350715@nixpkgs.nixlore.dev>
In-Reply-To: <108309.patch.4f927ee34182@nixpkgs.nixlore.dev>
References: <108309@nixpkgs.nixlore.dev> <108309.patch.4f927ee34182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108309#discussion_r551350715
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
> @@ -1,61 +1,116 @@
> [...]
> +, inih
> +, withWindowSystem ? "all"
> +, xorg
> +, libxkbcommon
>  , libGLU
> -, libheif
> +, wayland
> +, withFreeimage ? true

Uhm, these are a lot of flags. It would be easier if you could do something like
```
imv.override { formats = [ "jpeg" "png" "svg" ] };
```
It could be implemented with 
```
-Dlibjpeg=${boolToEnable (elem "jpeg" formats)}
```
