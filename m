From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] autogen: fix patchelf invocation to remove generic build path from rpath
Date: Tue, 02 Nov 2021 17:41:54 +0000
Message-ID: <126557.rc741328571@nixpkgs.nixlore.dev>
In-Reply-To: <126557.patch.efbeb4ee5bb4@nixpkgs.nixlore.dev>
References: <126557@nixpkgs.nixlore.dev> <126557.patch.efbeb4ee5bb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126557#discussion_r741328571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autogen/default.nix b/pkgs/development/tools/misc/autogen/default.nix
> @@ -79,9 +79,9 @@ stdenv.mkDerivation rec {
>      done
>  
>    '' + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
> -    # remove /build/** from RPATHs
> +    # remove build directory (/build/**, or /tmp/nix-build-**) from RPATHs
>      for f in "$bin"/bin/*; do
> -      local nrp="$(patchelf --print-rpath "$f" | sed -E 's@(:|^)/build/[^:]*:@\1@g')"
> +      local nrp="$(patchelf --print-rpath "$f" | sed -E 's@(:|^)'$NIX_BUILD_TOP'[^:]*:@\1@g')"

```suggestion
      local nrp="$(patchelf --print-rpath "$f" | sed -E 's@(:|^)'"$NIX_BUILD_TOP"'[^:]*:@\1@g')"
```
Not sure if we want to quote this or not.
