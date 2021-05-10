From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: fix darwin build
Date: Mon, 10 May 2021 16:39:14 +0000
Message-ID: <122468.rc629509867@nixpkgs.nixlore.dev>
In-Reply-To: <122468.patch.8c24e79c15ad@nixpkgs.nixlore.dev>
References: <122468@nixpkgs.nixlore.dev> <122468.patch.8c24e79c15ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122468#discussion_r629509867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
> @@ -26,8 +27,22 @@ mkDerivation {
> [...]
> +    prog=$out/Applications/Studio.app/Contents/MacOS/Studio
> +
> +    install_name_tool \
> +      -change libfive.dylib $out/lib/libfive.dylib \
> +      -change libfive-guile.dylib $out/lib/libfive-guile.dylib \
> +      $prog
> +
> +    wrapQtApp $prog

```suggestion
    install_name_tool \
      -change libfive.dylib $out/lib/libfive.dylib \
      -change libfive-guile.dylib $out/lib/libfive-guile.dylib \
      $out/Applications/Studio.app/Contents/MacOS/Studio

    wrapQtApp $out/Applications/Studio.app/Contents/MacOS/Studio
```
