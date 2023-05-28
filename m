From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: fix cross compilation to linux
Date: Sun, 28 May 2023 09:31:53 +0000
Message-ID: <234402.rc1208466699@nixpkgs.nixlore.dev>
In-Reply-To: <234402.rc1208103725@nixpkgs.nixlore.dev>
References: <234402@nixpkgs.nixlore.dev> <234402.rc1208103725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234402#discussion_r1208466699
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
> @@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
>    ]
>      # TODO make full dictionary
>      ++ lib.optional stdenv.hostPlatform.isMinGW "TARGET_OS=MINGW"
> +    ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform && stdenv.hostPlatform.isLinux) "TARGET_OS=Linux"

Done. Was considering adding `Darwin` as well but it's probably not necessary since atm we can't target Darwin from Linux right?
