From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.cudnn: fixes libcublas not found error #236070
Date: Thu, 20 Jul 2023 01:06:09 +0000
Message-ID: <243729.rc1268825286@nixpkgs.nixlore.dev>
In-Reply-To: <243729.rc1268824967@nixpkgs.nixlore.dev>
References: <243729@nixpkgs.nixlore.dev> <243729.rc1268824967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243729#discussion_r1268825286
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -94,6 +94,7 @@ in
>      # Without --add-needed autoPatchelf forgets $ORIGIN on cuda>=8.0.5.
>      postFixup = strings.optionalString (strings.versionAtLeast versionTriple "8.0.5") ''
>        patchelf $out/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so
> +    patchelf $out/lib/libcudnn_ops_infer.so --add-needed libcublas.so.11 --add-needed libcublasLt.so.11

I wonder if
```
patchelf $out/lib/libcudnn_ops_infer.so --add-needed libcublas.so --add-needed libcublasLt.so
```
would work following the style of the preceding line
