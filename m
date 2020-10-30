From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka-bin: add support for variants
Date: Fri, 30 Oct 2020 20:01:10 +0000
Message-ID: <101132.rc515348056@nixpkgs.nixlore.dev>
In-Reply-To: <101132.rc515346697@nixpkgs.nixlore.dev>
References: <101132@nixpkgs.nixlore.dev> <101132.rc515346697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101132#discussion_r515348056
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

yeah, that would be better. also, nice persistent home :grin:
