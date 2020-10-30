From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka-bin: add support for variants
Date: Fri, 30 Oct 2020 20:21:07 +0000
Message-ID: <101132.rc515356624@nixpkgs.nixlore.dev>
In-Reply-To: <101132.rc515346697@nixpkgs.nixlore.dev>
References: <101132@nixpkgs.nixlore.dev> <101132.rc515346697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101132#discussion_r515356624
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/bin.nix b/pkgs/data/fonts/iosevka/bin.nix
> @@ -1,19 +1,27 @@
> [...]
> +in stdenv.mkDerivation rec {
> +  pname = "${name}-bin";
> +  version = "3.7.1";
>  
> -  url = "https://github.com/be5invis/Iosevka/releases/download/v${version}/ttc-iosevka-${version}.zip";
> +  src = fetchurl {
> +    url = "https://github.com/be5invis/Iosevka/releases/download/v${version}/ttc-${name}-${version}.zip";
> +    sha256 = (import ./variants.nix).${name};

Now it looks like the following:

```
nix-repl> iosevka-bin.override { variant = "ss10"; }
«derivation /nix/store/m3ljgfq2gvsk5dvn94yxzlsyrrsx2vbk-iosevka-ss10-bin-3.7.1.drv»

nix-repl> iosevka-bin.override { variant = "nonexistent"; }
error: No such variant "nonexistent" for package iosevka-bin.
Valid variants are: aile, curly, curly-slab, etoile, slab, sparkle, ss01, ss02, ss03, ss04, ss05, ss06, ss07, ss08, ss09, ss10, ss11, ss12, ss13, ss14.

«derivation
```

ty re: home, I hadn't noticed that was visible ^_^
