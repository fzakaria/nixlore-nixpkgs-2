From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: fix cross compilation to linux
Date: Sun, 28 May 2023 08:39:01 +0000
Message-ID: <234402.rc1208439260@nixpkgs.nixlore.dev>
In-Reply-To: <234402.rc1208103725@nixpkgs.nixlore.dev>
References: <234402@nixpkgs.nixlore.dev> <234402.rc1208103725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234402#discussion_r1208439260
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
> @@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
>    ]
>      # TODO make full dictionary
>      ++ lib.optional stdenv.hostPlatform.isMinGW "TARGET_OS=MINGW"
> +    ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform && stdenv.hostPlatform.isLinux) "TARGET_OS=Linux"

> It avoids a rebuild which is nice if we wanna backport it

We have staging release branches. In general we should favour long term maintainability over whether we get to skip a backport.  (If you need it in a hurry, it's okay to do a no-rebuild version, but you should then PR staging to turn it into a rebuild.)

> I feel like it's better to let the upstream build system do its thing unless really necessary, because that's usually more robust to changes

IME it's more robust to have cross builds as close to native as possible, because it limits the scope for something to go wrong with the cross build, but not be noticed because it doesn't have as many users and isn't built on Hydra.
