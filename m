From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-port: fix build with clang 16 on x86_64-darwin
Date: Fri, 30 Jun 2023 14:17:07 +0000
Message-ID: <240654.rc1247920276@nixpkgs.nixlore.dev>
In-Reply-To: <240654.patch.cf77dee3ad8c@nixpkgs.nixlore.dev>
References: <240654@nixpkgs.nixlore.dev> <240654.patch.cf77dee3ad8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240654#discussion_r1247920276
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/cctools/port.nix b/pkgs/os-specific/darwin/cctools/port.nix
> @@ -37,9 +37,12 @@ stdenv.mkDerivation {
>  
>    nativeBuildInputs = [ autoconf automake libtool autoreconfHook installShellFiles ];
>    buildInputs = [ libuuid ]
> +    ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [ memstream ]

Is it possible to put `memstreamHook` here to avoid appending `env.NIX_LDFLAGS`?
