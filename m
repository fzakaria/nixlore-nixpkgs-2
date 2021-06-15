From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Flowblade
Date: Tue, 15 Jun 2021 01:33:13 +0000
Message-ID: <126569.rc651383274@nixpkgs.nixlore.dev>
In-Reply-To: <126569.patch.2ec8590e1957@nixpkgs.nixlore.dev>
References: <126569@nixpkgs.nixlore.dev> <126569.patch.2ec8590e1957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126569#discussion_r651383274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mlt/default.nix b/pkgs/development/libraries/mlt/default.nix
> @@ -16,18 +18,24 @@ stdenv.mkDerivation rec {
> [...]
>  
>    # Mostly taken from:
>    # http://www.kdenlive.org/user-manual/downloading-and-installing-kdenlive/installing-source/installing-mlt-rendering-engine
>    configureFlags = [
>      "--avformat-swscale" "--enable-gpl" "--enable-gpl3" "--enable-opengl"
> -  ];
> +  ]
> +  ++ lib.optional enablePython "--swig-languages=python";

```suggestion
  ] ++ lib.optional enablePython "--swig-languages=python";
```
