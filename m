From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] binaryen: 102 -> 105; emscripten: 3.0.0 -> 3.1.10
Date: Fri, 20 May 2022 15:36:54 +0000
Message-ID: <172741.rc878283292@nixpkgs.nixlore.dev>
In-Reply-To: <172741.patch.b9d66d358e88@nixpkgs.nixlore.dev>
References: <172741@nixpkgs.nixlore.dev> <172741.patch.b9d66d358e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172741#discussion_r878283292
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
> @@ -38,6 +39,10 @@ stdenv.mkDerivation rec {
>        src = ./0001-emulate-clang-sysroot-include-logic.patch;
>        resourceDir = "${llvmEnv}/lib/clang/${llvmPackages.release_version}/";
>      })
> +    (fetchpatch {
> +      url = "https://github.com/emscripten-core/emscripten/pull/16986.patch";
> +      sha256 = "0wbnvdy6gyizmrvqwbdz9k2cs9cmni49iqn1hggsfcnkwn2qlddp";

```suggestion
      # https://github.com/emscripten-core/emscripten/pull/16986
      url = "https://github.com/emscripten-core/emscripten/commit/d5ef6937fe395488e23a82c1e582a7ea5c2dab83.patch";
      sha256 = "sha256-YX5DG8i5x6S7XnU58etEapDd+o5SuzbFIGv8v/9+T3E=";
```
Might be cleaner to reference the actual commit that got merged upstream (also, the `sha` on the PR's patch was causing an error for me -- I had to run nix-build twice to get a working one), and then note the PR via a comment.
