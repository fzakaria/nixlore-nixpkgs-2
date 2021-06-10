From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add support for cross compiling to ESP MCUs
Date: Thu, 10 Jun 2021 08:56:12 +0000
Message-ID: <112401.rc648989964@nixpkgs.nixlore.dev>
In-Reply-To: <112401.patch.76e3852f3dbb@nixpkgs.nixlore.dev>
References: <112401@nixpkgs.nixlore.dev> <112401.patch.76e3852f3dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112401#discussion_r648989964
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -125,7 +135,10 @@ stdenv.mkDerivation {
>      # RUNPATH instead of RPATH on binaries.  This is important because
>      # RUNPATH can be overriden using LD_LIBRARY_PATH at runtime.
>      "--enable-new-dtags"
> -  ] ++ lib.optionals gold [ "--enable-gold" "--enable-plugins" ];
> +  ] ++ (lib.optionals gold [ "--enable-gold" "--enable-plugins" ])
> +
> +  # Git-based builds default to building both binutils and gdb at once. 
> +  ++ (lib.optional stdenv.targetPlatform.isXtensa "--disable-gdb");

We can pass this option by default, no?
