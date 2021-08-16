From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: fix musl build
Date: Mon, 16 Aug 2021 07:41:36 +0000
Message-ID: <134293.rc689305817@nixpkgs.nixlore.dev>
In-Reply-To: <134293@nixpkgs.nixlore.dev>
References: <134293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134293#discussion_r689305817
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
> @@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ which ]
>      ++ lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ];
>  
> +  NIX_CFLAGS_COMPILE = lib.optional stdenv.hostPlatform.isMusl "-fPIC";

This is not precise enough `stdenv.hostPlatform.isMusl` is `true` for `pkgsStatic` also which is working fine. I hope we can fix the issue via the configure script somehow?!
