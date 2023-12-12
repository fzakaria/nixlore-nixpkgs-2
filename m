From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] translatelocally: update, fix aarch64, add model pkgs
Date: Tue, 12 Dec 2023 06:45:23 +0000
Message-ID: <258261.rc1423500309@nixpkgs.nixlore.dev>
In-Reply-To: <258261.patch.a6515b40d182@nixpkgs.nixlore.dev>
References: <258261@nixpkgs.nixlore.dev> <258261.patch.a6515b40d182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258261#discussion_r1423500309
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/translatelocally/default.nix b/pkgs/applications/misc/translatelocally/default.nix
> @@ -26,6 +27,11 @@ in stdenv.mkDerivation (finalAttrs: {
>        3rd_party/bergamot-translator/3rd_party/marian-dev/src/common/git_revision.h
>    '';
>  
> +  # https://github.com/XapaJIaMnu/translateLocally/blob/81ed8b9/.github/workflows/build.yml#L330
> +  postConfigure = lib.optionalString stdenv.isAarch64 ''
> +    bash /build/source/cmake/fix_ruy_build.sh /build/source /build/source/build

Does not make any assumptions about `$NIX_BUILD_TOP` and `src.name`

```suggestion
    bash ./cmake/fix_ruy_build.sh . ./build
```
