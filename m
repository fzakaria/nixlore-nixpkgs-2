From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: fix build on armv7l-linux
Date: Mon, 07 Feb 2022 01:39:42 +0000
Message-ID: <158419.rc800268311@nixpkgs.nixlore.dev>
In-Reply-To: <158419.patch.7a9b09b2a5ee@nixpkgs.nixlore.dev>
References: <158419@nixpkgs.nixlore.dev> <158419.patch.7a9b09b2a5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158419#discussion_r800268311
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/http-parser/default.nix b/pkgs/development/libraries/http-parser/default.nix
> @@ -12,7 +12,11 @@ stdenv.mkDerivation rec {
>    };
>  
>    NIX_CFLAGS_COMPILE = "-Wno-error";
> -  patches = [ ./build-shared.patch ];
> +  patches = [ ./build-shared.patch ] ++ lib.optionals stdenv.isAarch32
> +            [(fetchpatch {
> +              url = "https://github.com/nodejs/http-parser/commit/4f15b7d510dc7c6361a26a7c6d2f7c3a17f8d878.patch";

Please also refer to the PR with a comment, this way reviewers can more easily validate the authenticity

```suggestion
              # https://github.com/nodejs/http-parser/pull/510
              url = "https://github.com/nodejs/http-parser/commit/4f15b7d510dc7c6361a26a7c6d2f7c3a17f8d878.patch";
```
