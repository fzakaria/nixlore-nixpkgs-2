From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix for python 3.11
Date: Tue, 11 Jul 2023 19:43:53 +0000
Message-ID: <242877.rc1260203511@nixpkgs.nixlore.dev>
In-Reply-To: <242877.patch.9f9b8a073346@nixpkgs.nixlore.dev>
References: <242877@nixpkgs.nixlore.dev> <242877.patch.9f9b8a073346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242877#discussion_r1260203511
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -114,6 +114,10 @@ stdenv.mkDerivation {
>      sha256 = "sha256-KlmIbixcds6GyKYt1fx5BxDIrU7msrgDdYo9Va/KJR4=";
>    });
>  
> +  postPatch = lib.optional (enablePython && (version == "1.79.0" || version == "1.80.0")) ''
> +    sed -i '/Py_TPFLAGS_HAVE_GC/d' libs/python/src/object/enum.cpp
> +  '';
> +

Can we fetch the patch and apply it for better self-documentation? I tested the following, which seems to work:
```
  ++ lib.optionals (lib.versionOlder version "1.81") [
    (fetchpatch {
      name = "python311-compatibility.patch";
      url = "https://github.com/boostorg/python/commit/a218babc8daee904a83f550fb66e5cb3f1cb3013.patch";
      hash = "sha256-IHxLtJBx0xSy7QEr8FbCPofsjcPuSYzgtPwDlx1JM+4=";
      stripLen = 1;
      extraPrefix = "libs/python/";
    })
  ];
```
1. I tested that this applies cleanly to `boost175`, `boost177`, and `boost178` (and that `boost175` builds). Since `boost179` is the default, I expect that applying the patch to these three too will not trigger too many rebuilds.
2. Since the number of rebuilds is already very high, perhaps we can just apply the patch regardless of whether `enablePython` is requested for simplicity.
