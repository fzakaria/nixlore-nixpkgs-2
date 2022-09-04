From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_elmerfem:_9.0_=E2=86=92_unstable-2022-08-30?=
Date: Sun, 04 Sep 2022 16:10:38 +0000
Message-ID: <189014.rc962337531@nixpkgs.nixlore.dev>
In-Reply-To: <189014.patch.004d22dc80f5@nixpkgs.nixlore.dev>
References: <189014@nixpkgs.nixlore.dev> <189014.patch.004d22dc80f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189014#discussion_r962337531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/elmerfem/default.nix b/pkgs/applications/science/physics/elmerfem/default.nix
> @@ -1,68 +1,78 @@
> [...]
> +    rev = "3eafebb4a0287c435376207e15003bf32ffb11e3";
> +    hash = "sha256-2lVJmbFBDnUo+bw/AILzUncOJM4B7eAW0mosmsAWANI=";
>    };
>  
> +  storepath = placeholder "out";
> +
> +  cmakeFlags = [
> +    "-DELMER_INSTALL_LIB_DIR=${storepath}/lib"

```suggestion
  cmakeFlags = [
    "-DELMER_INSTALL_LIB_DIR=${placeholder "out"}/lib"
```
