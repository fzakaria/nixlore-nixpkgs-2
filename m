From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signalbackup-tools: 20220711 -> 20220810
Date: Thu, 11 Aug 2022 17:58:43 +0000
Message-ID: <185963.rc943767945@nixpkgs.nixlore.dev>
In-Reply-To: <185963.rc943052218@nixpkgs.nixlore.dev>
References: <185963@nixpkgs.nixlore.dev> <185963.rc943052218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185963#discussion_r943767945
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
> @@ -1,30 +1,31 @@
> [...]
>    ];
> -  buildPhase = ''
> -    $CXX $buildFlags */*.cc *.cc -lcrypto -lsqlite3 -o signalbackup-tools
> +
> +  buildInputs = [ openssl sqlite ];
> +  buildPhase = lib.optionalString stdenv.isDarwin ''
> +    export CXXFLAGS="-Wall -Wextra -Wshadow -Wold-style-cast -Woverloaded-virtual -pedantic -O3"
> +    export LDFLAGS="-Wall -Wextra -O3"

In [`BUILDSCRIPT_MULTIPROC.bash44`](https://github.com/bepaald/signalbackup-tools/blob/a81baf25b6ba63da7d30d9a239e5b4bbc8d1ab4f/BUILDSCRIPT_MULTIPROC.bash44) these variables are defined as follows:

```bash
CXXFLAGS="${CXXFLAGS:--Wall -Wextra -Wshadow -Wold-style-cast -Woverloaded-virtual -pedantic -O3 -flto}"
LDFLAGS="${LDFLAGS:--Wall -Wextra -Wl,-z,now -Wl,--as-needed -O3 -s -flto=auto}"
```

Link time optimization currently doesn't work on for Darwin in `nixpkgs`, so the `-flto` flag in `CXXFLAGS` leads to linker errors. The linker on Darwin doesn't support the `-z` or `--as-needed` flags, and the `-s` is obsolete, so those all need to be removed from `LDFLAGS`.
