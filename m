From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka-bin: add support for variants
Date: Fri, 30 Oct 2020 19:59:40 +0000
Message-ID: <101132.rc515347364@nixpkgs.nixlore.dev>
In-Reply-To: <101132.rc515346697@nixpkgs.nixlore.dev>
References: <101132@nixpkgs.nixlore.dev> <101132.rc515346697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101132#discussion_r515347364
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

```
nix-repl> iosevka-bin.override { variant = "nonexistent"; }
error: attribute 'iosevka-nonexistent' missing, at /persist/home/src/nixpkgs/pkgs/data/fonts/iosevka/bin.nix:13:14
«derivation
```

I could add a throw if you'd like.
