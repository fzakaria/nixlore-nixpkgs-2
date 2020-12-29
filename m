From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Xonotic fix 2
Date: Tue, 29 Dec 2020 04:08:47 +0000
Message-ID: <90282.rc549560942@nixpkgs.nixlore.dev>
In-Reply-To: <90282.patch.fac167cf3019@nixpkgs.nixlore.dev>
References: <90282@nixpkgs.nixlore.dev> <90282.patch.fac167cf3019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90282#discussion_r549560942
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
> @@ -98,32 +101,46 @@ let
> [...]
> +          --add-needed ${libtheora.out}/lib/libtheoradec.so \
> +          --add-needed ${libpng.out}/lib/libpng16.so \
> +          --add-needed ${freetype.out}/lib/libfreetype.so \
> +    '';
> +
> +    postFixup =
> +      lib.optionalString withDedicated (''
> +          patchelf '' + commonPatchelfArgs + ''

Nitpicks:
Maybe change the indentation to two spaces more than the previous line?
Maybe use `${commonPatchelfArgs}` instead of `'' + commonPatchelfArgs + ''`?
