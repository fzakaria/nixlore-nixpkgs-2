From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka-bin: add support for variants
Date: Fri, 30 Oct 2020 19:58:16 +0000
Message-ID: <101132.rc515346697@nixpkgs.nixlore.dev>
In-Reply-To: <101132.patch.d3025ee8c62c@nixpkgs.nixlore.dev>
References: <101132@nixpkgs.nixlore.dev> <101132.patch.d3025ee8c62c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101132#discussion_r515346697
X-GitHub-Login: worldofpeace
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

what happens if I specify a variant that doesn't exists? should there be an `or` and a `throw` message for that?
