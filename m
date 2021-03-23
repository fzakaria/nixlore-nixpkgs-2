From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waffle: 1.6.1 -> 1.7.0
Date: Tue, 23 Mar 2021 14:35:23 +0000
Message-ID: <117346.rc599626983@nixpkgs.nixlore.dev>
In-Reply-To: <117346.patch.659c7dce1711@nixpkgs.nixlore.dev>
References: <117346@nixpkgs.nixlore.dev> <117346.patch.659c7dce1711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117346#discussion_r599626983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/waffle/default.nix b/pkgs/development/libraries/waffle/default.nix
> @@ -1,36 +1,39 @@
> [...]
>  , useGbm ? true, mesa ? null, libudev ? null
>  }:
>  
>  assert x11Support -> (libxcb != null && libX11 != null);
> -assert waylandSupport -> wayland != null;
> +assert waylandSupport -> (wayland != null && wayland-protocols != null);
>  assert useGbm -> (mesa != null && libudev != null);
>  assert with stdenv.hostPlatform; isUnix && !isDarwin -> libglvnd != null;

```suggestion
```
