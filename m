From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv: enable swift support
Date: Mon, 27 Feb 2023 17:30:13 +0000
Message-ID: <214944.rc1119062424@nixpkgs.nixlore.dev>
In-Reply-To: <214944.patch.8a28ae851dee@nixpkgs.nixlore.dev>
References: <214944@nixpkgs.nixlore.dev> <214944.patch.8a28ae851dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214944#discussion_r1119062424
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -66,7 +66,7 @@
>  , sdl2Support        ? true,           SDL2
>  , sixelSupport       ? false,          libsixel
>  , speexSupport       ? true,           speex
> -, swiftSupport       ? false,          swift
> +, swiftSupport       ? stdenv.isDarwin, swift

Might it be worth doing this for the time being and merging?

```suggestion
, swiftSupport       ? stdenv.isDarwin && stdenv.isAarch64, swift
```
