From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cimg lockstep
Date: Sun, 30 Apr 2023 01:42:37 +0000
Message-ID: <228986.rc1181150307@nixpkgs.nixlore.dev>
In-Reply-To: <228986.rc1181137622@nixpkgs.nixlore.dev>
References: <228986@nixpkgs.nixlore.dev> <228986.rc1181137622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228986#discussion_r1181150307
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/gmic/default.nix b/pkgs/tools/graphics/gmic/default.nix
> @@ -70,48 +62,60 @@ stdenv.mkDerivation rec {
> [...]
> +    # TODO: build this from source
> +    # Reference: src/Makefile, directive gmic_stdlib.h
> +    gmic_stdlib = fetchurl {
> +      name = "gmic_stdlib.h";
> +      url = "http://gmic.eu/gmic_stdlib${lib.replaceStrings ["."] [""] finalAttrs.version}.h";
> +      hash = "sha256-ExMCxFkkctqrdSy5M/TXD5GBRmRA9YEdsYW8nWiTEYY=";
> +    };
> +  in ''

> Oh frak, this is self-referent! It uses gmic to generate gmic-stdlib!

Yep, I noticed that too when I last looked at it...

We only started needing to download it separately when we started needing to pull the main sources from GitHub (since the tarball actually has the file already in it). We had to pull from GitHub since the CMake files stopped being included with the tarball a few versions back (#179646)

We could perhaps switch to the Makefile-based G'MIC build which is included in the tarball, but I'm not sure we can get G'MIC-Qt to find that properly without the generated CMake file...

It's a bit of a mess tbh so downloading is probably best for now
