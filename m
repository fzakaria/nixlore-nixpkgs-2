From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: fix cross compilation to linux
Date: Sun, 28 May 2023 00:02:29 +0000
Message-ID: <234402.rc1208198479@nixpkgs.nixlore.dev>
In-Reply-To: <234402.rc1208103725@nixpkgs.nixlore.dev>
References: <234402@nixpkgs.nixlore.dev> <234402.rc1208103725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234402#discussion_r1208198479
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

Two reasons:
- It avoids a rebuild which is nice if we wanna backport it
- I feel like it's better to let the upstream build system do its thing unless really necessary, because that's usually more robust to changes

Both of these are minor though, so I'm happy to change it if you feel like they don't matter.
