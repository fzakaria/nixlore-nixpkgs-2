From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liburing: fix build on armv6l
Date: Tue, 11 Jan 2022 06:26:53 +0000
Message-ID: <154393.rc781788899@nixpkgs.nixlore.dev>
In-Reply-To: <154393.patch.ece19566e550@nixpkgs.nixlore.dev>
References: <154393@nixpkgs.nixlore.dev> <154393.patch.ece19566e550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154393#discussion_r781788899
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liburing/default.nix b/pkgs/development/libraries/liburing/default.nix
> @@ -43,6 +43,15 @@ stdenv.mkDerivation rec {
>      cp ./examples/ucontext-cp $bin/bin/io_uring-ucontext-cp
>    '';
>  
> +  # fix for compilation on 32-bit ARM, merged by upstream but not released; remove when
> +  # upstream releases an update
> +  patches = lib.optional stdenv.isAarch32 [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/axboe/liburing/pull/433.patch";

```suggestion
      url = "https://github.com/axboe/liburing/commit/e75a6cfa085fc9b5dbf5140fc1efb5a07b6b829e.diff";
```
