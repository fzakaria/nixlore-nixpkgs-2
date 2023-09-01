From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Call for help: build failure: tensorflow
Date: Fri, 01 Sep 2023 01:06:14 +0000
Message-ID: <250245.c1701970728@nixpkgs.nixlore.dev>
In-Reply-To: <250245@nixpkgs.nixlore.dev>
References: <250245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250245#issuecomment-1701970728
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted to update tensorflow to 2.13.

First ran into https://github.com/tensorflow/tensorflow/issues/60667 for which I found a patch from Conda's packaging of 2.12.1 at https://github.com/conda-forge/tensorflow-feedstock/blob/main/recipe/patches/0002-fix-genproto.patch, and also found that another of their patches resolved a subsequent error. It's now failing with:

```
ERROR: /build/output/external/pybind11_protobuf/pybind11_protobuf/BUILD:46:15: no such target '@com_google_protobuf//:proto_api': target 'proto_api' not declared in package '' (did you mean 'protobuf'?) defined by /build/output/external/com_google_protobuf/BUILD.bazel and referenced by '@pybind11_protobuf//pybind11_protobuf:proto_cast_util'
```

which looks like it's new in 2.13, and is being worked on by the Conda packagers at https://github.com/conda-forge/tensorflow-feedstock/pull/329 but I wasn't able to solve it by adapting their patch.

Pushed my changes to https://github.com/NixOS/nixpkgs/compare/master...kevinmehall:nixpkgs:tensorflow. Hoping someone who knows Bazel can pick up where I left off.
