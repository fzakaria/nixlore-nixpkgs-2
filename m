From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: fix build on aarch64-darwin
Date: Thu, 10 Nov 2022 12:31:10 +0000
Message-ID: <200391.rc1019041865@nixpkgs.nixlore.dev>
In-Reply-To: <200391.rc1018641715@nixpkgs.nixlore.dev>
References: <200391@nixpkgs.nixlore.dev> <200391.rc1018641715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200391#discussion_r1019041865
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
> @@ -77,6 +78,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ python3 pkg-config makeWrapper ];
>  
>    buildInputs =  [ jansson pcre libxcrypt ]
> +              ++ lib.optionals stdenv.isDarwin [ expat zlib ]

Done.
