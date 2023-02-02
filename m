From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] meson: fix checks on darwin
Date: Thu, 02 Feb 2023 12:22:33 +0000
Message-ID: <214046.rc1094450236@nixpkgs.nixlore.dev>
In-Reply-To: <214046.rc1094431680@nixpkgs.nixlore.dev>
References: <214046@nixpkgs.nixlore.dev> <214046.rc1094431680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214046#discussion_r1094450236
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -70,12 +75,19 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -  ];
> +  ]
> +    # Nixpkgs cctools does not have bitcode support.
> +    ++ lib.optional stdenv.isDarwin ./disable-bitcode.patch;
> +
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    rm -r 'test cases/osx/7 bitcode'
> +  '';

Or prepend it to checkPhase? Anyway we have to fix it before the next cycle.
