From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cbc: 2.10.3 -> 2.10.4
Date: Sat, 13 Feb 2021 22:40:13 +0000
Message-ID: <112951.rc575723054@nixpkgs.nixlore.dev>
In-Reply-To: <112951.patch.aadc742643d8@nixpkgs.nixlore.dev>
References: <112951@nixpkgs.nixlore.dev> <112951.patch.aadc742643d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112951#discussion_r575723054
X-GitHub-Login: andersk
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

`abseil-cpp` and `protobuf` are part of the public interface (`#include`d from many files in `include/ortools`), so should be propagated.
