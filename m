From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Thu, 11 Jan 2024 17:44:38 +0000
Message-ID: <260745.rc1449203406@nixpkgs.nixlore.dev>
In-Reply-To: <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1449203406
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -152,9 +189,20 @@ stdenv.mkDerivation rec {
>      "-Donnxruntime_USE_FULL_PROTOBUF=OFF"
>    ] ++ lib.optionals pythonSupport [
>      "-Donnxruntime_ENABLE_PYTHON=ON"
> +  ] ++ lib.optionals cudaSupport [
> +    "-DFETCHCONTENT_SOURCE_DIR_CUTLASS=${cutlass}"

Does their `FetchContent_MakeDeclare` include `FIND_PACKAGE_ARGS`? If not, it's probably a good idea to contact upstream and ask them to


Meantime you could also try https://cmake.org/cmake/help/latest/module/FetchContent.html#variable:FETCHCONTENT_TRY_FIND_PACKAGE_MODE
