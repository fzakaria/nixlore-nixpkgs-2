From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cimg lockstep
Date: Sat, 29 Apr 2023 22:51:18 +0000
Message-ID: <228986.rc1181137622@nixpkgs.nixlore.dev>
In-Reply-To: <228986.patch.3765b2a1ee33@nixpkgs.nixlore.dev>
References: <228986@nixpkgs.nixlore.dev> <228986.patch.3765b2a1ee33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228986#discussion_r1181137622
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

This will make it more difficult to override because overriding `version` still requires this hash on `gmic_stdlib` to be changed (and before `gmic.overrideAttrs (oldAttrs: { version = ...; src = ...; gmic_stdlib = ...; })` would have been an option)

Maybe the derivation should just use `srcs` instead?
