From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Thu, 25 Aug 2022 00:22:38 +0000
Message-ID: <183051.c1226627138@nixpkgs.nixlore.dev>
In-Reply-To: <183051@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#issuecomment-1226627138
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately rebasing with https://github.com/NixOS/nixpkgs/pull/184395 merged hasn't magically fixed the darwin build.

- ~Bazel fails to find `libtool`.~ I think this is fixed by adding `cctools` to `nativeBuildInputs` (https://github.com/mcwitt/nixpkgs/commit/4f8786c6d02dd1690ee74d72610c4c9ceb9ec23a)
- `ERROR: /private/tmp/nix-build-bazel-build-jaxlib-0.3.15.drv-0/output/external/llvm-project/mlir/BUILD.bazel:6549:11: Compiling mlir/lib/TableGen/Argument.cpp failed: undeclared inclusion(s) in rule '@llvm-project//mlir:TableGen'` ([log](https://logs.nix.ci/?key=nixos/nixpkgs.183051&attempt_id=fe336da2-c899-425e-b4fc-a0e9328d45b0)). @uri-canva do you have any insight here?
