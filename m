From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cimg lockstep
Date: Sat, 29 Apr 2023 23:39:31 +0000
Message-ID: <228986.rc1181141283@nixpkgs.nixlore.dev>
In-Reply-To: <228986.rc1181137622@nixpkgs.nixlore.dev>
References: <228986@nixpkgs.nixlore.dev> <228986.rc1181137622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228986#discussion_r1181141283
X-GitHub-Login: AndersonTorres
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

Oh frak, this is self-referent! It uses gmic to generate gmic-stdlib!

https://github.com/GreycLab/gmic/blob/cc41e1d5de0fd01f6ae48d5d8df6fc73a9188558/src/Makefile#L735

I need to re-read all theory about bootstrap in Nixpkgs...
