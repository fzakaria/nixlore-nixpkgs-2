From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libspatialindex:_1.8.5_=E2=86=92_1.9.3?=
Date: Sun, 04 Sep 2022 10:48:23 +0000
Message-ID: <189409.rc962291885@nixpkgs.nixlore.dev>
In-Reply-To: <189409.patch.2dd6b9423439@nixpkgs.nixlore.dev>
References: <189409@nixpkgs.nixlore.dev> <189409.patch.2dd6b9423439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189409#discussion_r962291885
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspatialindex/default.nix b/pkgs/development/libraries/libspatialindex/default.nix
> @@ -1,20 +1,36 @@
> [...]
> +    hash = "sha256-zsvS0IkCXyuNLCQpccKdAsFKoq0l+y66ifXlTHLNTkc=";
>    };
>  
> -  enableParallelBuilding = true;
> +  patches = [
> +    # Allow building static libs
> +    (fetchpatch {
> +      url = "https://github.com/libspatialindex/libspatialindex/pull/183/commits/01cd00b58df983ab30aef164c13e216e9050851c.patch";

```suggestion
      name = "fix-static-lib-build.patch";
      url = "https://github.com/libspatialindex/libspatialindex/commit/caee28d84685071da3ff3a4ea57ff0b6ae64fc87";
```

Note caee28d84685071da3ff3a4ea57ff0b6ae64fc87 is the commit that actually made it into upstream's master branch.
