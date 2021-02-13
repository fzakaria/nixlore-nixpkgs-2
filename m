From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cbc: 2.10.3 -> 2.10.4
Date: Sat, 13 Feb 2021 22:51:51 +0000
Message-ID: <112951.rc575724105@nixpkgs.nixlore.dev>
In-Reply-To: <112951.rc575723054@nixpkgs.nixlore.dev>
References: <112951@nixpkgs.nixlore.dev> <112951.rc575723054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112951#discussion_r575724105
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
> @@ -43,14 +84,27 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +  buildInputs = [
> +    zlib
> +    bzip2
> +    python
>    ];
>    propagatedBuildInputs = [
> -    abseil-cpp gflags glog protobuf cbc

I was under the impression that they'd show up in the build closure because the full path would be included in the or-tools derivation even without having them in propagatedBuildInputs, but maybe that's incorrect because of static linking. Thanks for flagging.
