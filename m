From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python310Packages.paddlepaddle: init at 2.5.0
Date: Sat, 19 Aug 2023 14:37:13 +0000
Message-ID: <250115.rc1299205289@nixpkgs.nixlore.dev>
In-Reply-To: <250115.patch.b76661ef5d1d@nixpkgs.nixlore.dev>
References: <250115@nixpkgs.nixlore.dev> <250115.patch.b76661ef5d1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250115#discussion_r1299205289
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +      cudnn
> +    ])
> +  );
> +
> +  postFixup = lib.optionalString stdenv.isLinux ''
> +    function fixRunPath {
> +      p=$(patchelf --print-rpath $1)
> +      patchelf --set-rpath "$p:$libraryPath" $1

```suggestion
      patchelf --set-rpath "$p:$libraryPath" $1
      ${lib.optionalString cudaSupport ''
        addOpenGLRunpath $1
      ''}
```
