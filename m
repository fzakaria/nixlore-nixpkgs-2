From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tensorflow: 2.4.2 -> 2.7.0
Date: Wed, 24 Nov 2021 20:59:12 +0000
Message-ID: <147081.rc756417084@nixpkgs.nixlore.dev>
In-Reply-To: <147081.patch.148be0ecca65@nixpkgs.nixlore.dev>
References: <147081@nixpkgs.nixlore.dev> <147081.patch.148be0ecca65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147081#discussion_r756417084
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -4,15 +4,15 @@
> [...]
>  , termcolor, grpcio, six, wrapt, protobuf, tensorflow-estimator_2
>  , dill, flatbuffers-python, tblib, typing-extensions
>  # Common deps
>  , git, pybind11, which, binutils, glibcLocales, cython, perl
>  # Common libraries
>  , jemalloc, mpi, gast, grpc, sqlite, boringssl, jsoncpp
> -, curl, snappy, flatbuffers-core, lmdb-core, icu, double-conversion, libpng, libjpeg_turbo, giflib
> +, pkgs, re2, curl, snappy, flatbuffers-core, lmdb-core, icu, double-conversion, libpng, libjpeg_turbo, giflib

Given you need `pkgs` only to get ` protobuf` - consider passing in `protobuf` directly instead so that it's easier to override? (you'll need to rename either the native protobuf or the python one to avoid name collision, for `caffe2` it's the python one that gets renamed, for example)
