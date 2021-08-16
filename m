From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: fix musl build
Date: Mon, 16 Aug 2021 08:15:51 +0000
Message-ID: <134293.rc689328233@nixpkgs.nixlore.dev>
In-Reply-To: <134293.rc689305817@nixpkgs.nixlore.dev>
References: <134293@nixpkgs.nixlore.dev> <134293.rc689305817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134293#discussion_r689328233
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
> @@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ which ]
>      ++ lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ];
>  
> +  NIX_CFLAGS_COMPILE = lib.optional stdenv.hostPlatform.isMusl "-fPIC";

Hmm, good point. Perhaps a more correct approach is to compile with -fPIC whenever a .so will be built, i.e. when !stdenv.hostPlatform.isStatic.

I don't think this would enable PIC anywhere it wasn't before because:
* the `pic` hardening flag has been implicitly adding -fPIC for all current gnu64 builds
* afaik PIC is always needed to build a shared library

Does that sound correct?
