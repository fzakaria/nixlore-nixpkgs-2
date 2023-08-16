From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Wed, 16 Aug 2023 15:04:40 +0000
Message-ID: <249297.rc1296056186@nixpkgs.nixlore.dev>
In-Reply-To: <249297.rc1296042668@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.rc1296042668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1296056186
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/binary-hashes.nix b/pkgs/development/python-modules/paddlepaddle/binary-hashes.nix
> @@ -0,0 +1,31 @@
> [...]
> +    };
> +    aarch64-darwin = {
> +      platform = "macosx_11_0_arm64";
> +      hashes = {
> +        cp39 = "sha256-JhYNTOx1UkuNf/63lHXBDry6FQjPnbIB8jU5jKcyX2k=";
> +        cp310 = "sha256-4ltYEYm2OzPBc6D2bQt2dEh6Sz+5m1mMKGGYgQGLSAY=";
> +      };
> +    };

that is the fix I was about to suggest yeah.
let's leave the empty attrset
```
    aarch64-linux = {
      platform = "";
      hashes = {cp39 = ""; cp310 = "";};
    };
```
with a comment on top saying that this is just for ofborg.
