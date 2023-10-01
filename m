From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: or-tools
Date: Sun, 01 Oct 2023 03:34:15 +0000
Message-ID: <256266.c1741943265@nixpkgs.nixlore.dev>
In-Reply-To: <256266@nixpkgs.nixlore.dev>
References: <256266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256266#issuecomment-1741943265
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working on fixing/updating or-tools, but it isn't easy. pybind11_protobuf lacks a fully functional CMake build system (it primarily uses Bazel). Previously, it couldn't find system installations of its dependencies, but I fixed that in https://github.com/pybind/pybind11_protobuf/pull/128.

I then discovered that the CMake build didn't support installing the package, so I started working on fixing that here: https://github.com/lopsided98/pybind11_protobuf/commits/cmake-install. This mostly works, and should be enough to get the package working in nixpkgs, but there is one issue preventing me from submitting it upstream. pybind11_protobuf relies on a header (`proto_api.h`) that is not installed by protobuf (upstream refuses to fix this because it's "deprecated": https://github.com/protocolbuffers/protobuf/issues/9464). To work around this, pybind11_protobuf takes the header from `protobuf_SOURCE_DIR`, which works fine if I point `protobuf_SOURCE_DIR` at a Nix store path. The problem arises when pybind11_protobuf is built as an external project as part of the or-tools build (which we don't care about but have to support to submit this upstream), CMake complains because `protobuf_SOURCE_DIR` is in the build directory:
```
CMake Error in build/_deps/pybind11_protobuf-src/CMakeLists.txt:
  Target "pybind11_wrapped_proto_caster" INTERFACE_INCLUDE_DIRECTORIES
  property contains path:

    "/home/runner/work/or-tools/or-tools/build/_deps/protobuf-src"

  which is prefixed in the build directory.
```
There is no way to disable this check, so I'm not sure how to proceed. Even after this is fixed, or-tools will still need a patch to support a system installation of pybind11_protobuf.

I could just apply a bunch of non-upstreamable patches in nixpkgs, but I'm not fond of that approach. As a stopgap, I plan to make Python support optional and update to 9.7 with Python support marked as broken.
