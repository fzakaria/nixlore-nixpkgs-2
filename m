From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dwarf-fortress: customisation improvements and updates
Date: Thu, 17 Nov 2022 00:14:48 +0000
Message-ID: <201568.rc1024632204@nixpkgs.nixlore.dev>
In-Reply-To: <201568.patch.cff44486bc58@nixpkgs.nixlore.dev>
References: <201568@nixpkgs.nixlore.dev> <201568.patch.cff44486bc58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201568#discussion_r1024632204
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/wrapper/default.nix b/pkgs/games/dwarf-fortress/wrapper/default.nix
> @@ -16,46 +17,88 @@
>  , twbt
>  , themes ? { }
>  , theme ? null
> +, extraPackages ? [ ]
>    # General config options:
>  , enableIntro ? true
> -, enableTruetype ? true
> +, enableTruetype ? null # defaults to 24, see init.txt

Note that previously the `enableTruetype` setting had no effect, because the configuration builder looked for `[TRUETYPE:YES]` instead of `[TRUETYPE:24]`, so we are free to pick a new default (I picked `null`, which leaves the default value 24 unchanged).

The new configuration mechanism works regardless of the default setting.
