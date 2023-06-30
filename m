From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-port: fix build with clang 16 on x86_64-darwin
Date: Fri, 30 Jun 2023 21:11:57 +0000
Message-ID: <240654.rc1248288630@nixpkgs.nixlore.dev>
In-Reply-To: <240654.rc1247920276@nixpkgs.nixlore.dev>
References: <240654@nixpkgs.nixlore.dev> <240654.rc1247920276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240654#discussion_r1248288630
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/cctools/port.nix b/pkgs/os-specific/darwin/cctools/port.nix
> @@ -37,9 +37,12 @@ stdenv.mkDerivation {
>  
>    nativeBuildInputs = [ autoconf automake libtool autoreconfHook installShellFiles ];
>    buildInputs = [ libuuid ]
> +    ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [ memstream ]

I can do that. Since the hook also supplies the header, I’ve changed the patch to unconditionally use `open_memstream`. I’ll be pushing an updated commit once I’ve confirmed that it builds and works.
