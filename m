From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] meson: fix checks on darwin
Date: Fri, 17 Feb 2023 10:38:01 +0000
Message-ID: <214046.rc1109602724@nixpkgs.nixlore.dev>
In-Reply-To: <214046.patch.9ac97a794f45@nixpkgs.nixlore.dev>
References: <214046@nixpkgs.nixlore.dev> <214046.patch.9ac97a794f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214046#discussion_r1109602724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -70,12 +75,19 @@ python3.pkgs.buildPythonApplication rec {
>        url = "https://github.com/mesonbuild/meson/commit/a38ad3039d0680f3ac34a6dc487776c79c48acf3.patch";
>        hash = "sha256-9YaXwc+F3Pw4BjuOXqva4MD6DAxX1k5WLbn0xzwuEmw=";
>      })
> -  ];
> +  ]
> +    # Nixpkgs cctools does not have bitcode support.
> +    ++ lib.optional stdenv.isDarwin ./disable-bitcode.patch;

Ideally we would make the patch in a way that it works on all platforms and is not forgotten when someone on linux updates meson.

Already done in #214295
