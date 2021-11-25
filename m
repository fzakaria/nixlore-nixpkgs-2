From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tensorflow: 2.4.2 -> 2.7.0
Date: Thu, 25 Nov 2021 07:46:51 +0000
Message-ID: <147081.rc756638890@nixpkgs.nixlore.dev>
In-Reply-To: <147081.rc756417084@nixpkgs.nixlore.dev>
References: <147081@nixpkgs.nixlore.dev> <147081.rc756417084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147081#discussion_r756638890
X-GitHub-Login: veprbl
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

Nevermind. Turns out we can't use `protobuf` and `re2` – they are ignored on darwin and on linux they trigger the same issues as the ones we already have documented.
