From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib: support cross-compilation
Date: Thu, 07 Oct 2021 21:23:08 +0000
Message-ID: <140882.rc724543647@nixpkgs.nixlore.dev>
In-Reply-To: <140882.rc724482959@nixpkgs.nixlore.dev>
References: <140882@nixpkgs.nixlore.dev> <140882.rc724482959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140882#discussion_r724543647
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hamlib/default.nix b/pkgs/development/libraries/hamlib/default.nix
> @@ -27,11 +28,14 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [
>      swig
>      pkg-config
>      libtool
> -  ];
> +    python3
> +  ] ++ lib.optionals pythonBindings [ python3 ]
> +    ++ lib.optionals tclBindings [ tcl ];

I prefer keeping it like this, but either way is fine by me.
