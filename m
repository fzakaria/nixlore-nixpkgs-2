From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine update: 6.3 -> 6.4
Date: Tue, 06 Feb 2024 11:24:44 +0000
Message-ID: <117120.rc1479619729@nixpkgs.nixlore.dev>
In-Reply-To: <117120.rc598310079@nixpkgs.nixlore.dev>
References: <117120@nixpkgs.nixlore.dev> <117120.rc598310079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117120#discussion_r1479619729
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/default.nix b/pkgs/misc/emulators/wine/default.nix
> @@ -44,7 +44,7 @@
>    sdlSupport ? false,
>    faudioSupport ? false,
>    vkd3dSupport ? false,
> -  mingwSupport ? false,
> +  mingwSupport ? wineRelease != "stable",

The `minimal` wine package uses the defaults, so I think it makes sense to keep as many things as possible disabled to make it truly minimal - `base` and `full` enable it. In fact, I would probably also prefer it if `waylandSupport ? false` and instead we set it to `stdenv.isLinux` for `base` and above.
