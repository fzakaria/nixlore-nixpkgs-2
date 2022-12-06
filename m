From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_rocm-related:_5.3.3_=E2=86=92_5.4.0?=
Date: Tue, 06 Dec 2022 01:49:16 +0000
Message-ID: <204378.rc1040338659@nixpkgs.nixlore.dev>
In-Reply-To: <204378.rc1040115477@nixpkgs.nixlore.dev>
References: <204378@nixpkgs.nixlore.dev> <204378.rc1040115477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204378#discussion_r1040338659
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hipcub/default.nix b/pkgs/development/libraries/hipcub/default.nix
> @@ -16,9 +16,12 @@
>  }:
>  
>  # CUB can also be used as a backend instead of rocPRIM.
> -stdenv.mkDerivation (finalAttrs: {
> +let
> +  srcOwner = "ROCmSoftwarePlatform";
> +  srcRepo = "hipCUB";

One option we have is something like this:
```nix
stdenv.mkDerivation (finalAttrs: {
  pname = "clang-ocl";
  version = "5.4.0";

  src = fetchFromGitHub {
    owner = finalAttrs.passthru.owner;
    repo = finalAttrs.passthru.repo;
    rev = "rocm-${finalAttrs.version}";
    hash = "sha256-uMSvcVJj+me2E+7FsXZ4l4hTcK6uKEegXpkHGcuist0=";
  };

  passthru = {
    owner = "RadeonOpenCompute";
    repo = "clang-ocl";
    
    updateScript = rocmUpdateScript {
      inherit (finalAttrs) pname;
      inherit (finalAttrs.passthru) owner repo;
    };
  };
})
```
...And changing ``name`` in the update script to ``pname`` so we can just easily inherit it, but honestly it seems pointless unless we absolutely need to retain information that we somehow can't with ``let ... in``
