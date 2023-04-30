From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cimg lockstep
Date: Sun, 30 Apr 2023 01:44:51 +0000
Message-ID: <228986.rc1181150420@nixpkgs.nixlore.dev>
In-Reply-To: <228986.rc1181137622@nixpkgs.nixlore.dev>
References: <228986@nixpkgs.nixlore.dev> <228986.rc1181137622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228986#discussion_r1181150420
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

Also I think it may have broken the updateScript when it wasn't an attr on the derivation anymore, but I'd have to double check to be sure

Either way, just pulling it back out right now looks good, thanks!
