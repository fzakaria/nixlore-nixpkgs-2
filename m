From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine update: 6.3 -> 6.4
Date: Sun, 21 Mar 2021 21:17:38 +0000
Message-ID: <117120.rc598339320@nixpkgs.nixlore.dev>
In-Reply-To: <117120.rc598310079@nixpkgs.nixlore.dev>
References: <117120@nixpkgs.nixlore.dev> <117120.rc598310079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117120#discussion_r598339320
X-GitHub-Login: veprbl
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

It is quite unintuitive API to have `wine.override { wineRelease = "staging"; }` differ from `wine` in more than one way.
