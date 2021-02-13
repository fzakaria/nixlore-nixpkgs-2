From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cbc: 2.10.3 -> 2.10.4
Date: Sat, 13 Feb 2021 23:20:40 +0000
Message-ID: <112951.rc575726625@nixpkgs.nixlore.dev>
In-Reply-To: <112951.rc575723054@nixpkgs.nixlore.dev>
References: <112951@nixpkgs.nixlore.dev> <112951.rc575723054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112951#discussion_r575726625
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

They do show up in the build closure of or-tools, but they need to be propagated into the build closure of other derivations that use or-tools, in order for `#include`s like these to resolve when compiling against the C library.
```console
$ grep '#include' /nix/store/ds0bg62b2a7l3adhy4kgrxn0r356ghch-or-tools-8.1/include/ortools/base/file.h
#include <cstdio>
#include <cstdlib>
#include <string>
#include "absl/status/status.h"
#include "absl/strings/string_view.h"
#include "google/protobuf/descriptor.h"
#include "google/protobuf/io/tokenizer.h"
#include "google/protobuf/message.h"
#include "google/protobuf/text_format.h"
#include "ortools/base/integral_types.h"
#include "ortools/base/logging.h"
```
