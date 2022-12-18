From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroarch: add with{Assets,CoreInfo} options, libretro: unstable-2022-11-21 -> unstable-2022-12-20
Date: Sun, 18 Dec 2022 16:40:34 +0000
Message-ID: <206707.rc1051631061@nixpkgs.nixlore.dev>
In-Reply-To: <206707@nixpkgs.nixlore.dev>
References: <206707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206707#discussion_r1051631061
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/point-assets-core-info-paths-to-out.patch b/pkgs/applications/emulators/retroarch/point-assets-core-info-paths-to-out.patch
> @@ -0,0 +1,126 @@
> [...]
> ++   fill_pathname_join(g_defaults.dirs[DEFAULT_DIR_CORE_INFO], "$out",
> ++         "share/libretro/info", sizeof(g_defaults.dirs[DEFAULT_DIR_CORE_INFO]));
> + #endif
> +    fill_pathname_join(g_defaults.dirs[DEFAULT_DIR_AUTOCONFIG], base_path,
> +          "autoconfig", sizeof(g_defaults.dirs[DEFAULT_DIR_AUTOCONFIG]));
> +
> +-   if (path_is_directory("/usr/local/share/retroarch/assets"))
> ++   if (path_is_directory("@out@/local/share/retroarch/assets"))

Upstream hardcodes `/usr/local/` as prefix? IMO, making the prefix configurable upstream would be preferred over maintaining this patch in nixpkgs.
