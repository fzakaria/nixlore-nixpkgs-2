From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_x86=5F64-darwin:_fix_packages_that_won?= =?utf-8?q?=E2=80=99t_build?=
Date: Sun, 10 Jul 2022 13:45:25 +0000
Message-ID: <180931.rc917398621@nixpkgs.nixlore.dev>
In-Reply-To: <180931.patch.b6f49f880620@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev> <180931.patch.b6f49f880620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931#discussion_r917398621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/rustpython/default.nix b/pkgs/development/interpreters/python/rustpython/default.nix
> @@ -17,6 +18,15 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "sha256-YwGfXs3A5L/18mHnnWubPU3Y8EI9uU3keJ2HJnnTwv0=";
>    };
>  
> +  patches = [
> +    # Patched needed because this version does not build with recent versions of Rust.
> +    # See: https://github.com/RustPython/RustPython/issues/3614
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/RustPython/RustPython/pull/3615.diff";

```suggestion
      url = "https://github.com/RustPython/RustPython/commit/61f7d241c0d7acca626a8e932b71e8ac5871362d.patch";
```
