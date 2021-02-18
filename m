From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm: TODO: Update maintainers and add an update script
Date: Thu, 18 Feb 2021 12:55:16 +0000
Message-ID: <100725.c781323979@nixpkgs.nixlore.dev>
In-Reply-To: <100725@nixpkgs.nixlore.dev>
References: <100725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100725#issuecomment-781323979
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could probably extend my hacky script to verify the hashes so that it can update them as well.

I didn't have time to extend/improve it but here is my script in case anyone ever needs to verify (or manually update) the LLVM source hashes (e.g. https://github.com/NixOS/nixpkgs/pull/110631#issuecomment-781312131):
```bash
#!/usr/bin/env bash

# Usage example: ./llvm.sh 11

set -eu

export VERSION="$1"
export ATTRSET="llvmPackages_$VERSION"

export SOURCES=(
  "clang-unwrapped.src"
  "compiler-rt.src"
  "clang-unwrapped.clang-tools-extra_src"
  "libcxx.src"
  "libcxxabi.src"
  "libunwind.src"
  "lld.src"
  "lldb.src"
  "llvm.src"
  "llvm.polly_src"
  "openmp.src"
)

for SOURCE in "${SOURCES[@]}"; do
  nix-build -A "$ATTRSET.$SOURCE"
  nix-build -A "$ATTRSET.$SOURCE" --check
done

echo OK
```

Note: This isn't ideal though as it e.g. should still be susceptible to MITM attacks (using `nix-prefetch-url` would be better and should be used for an automatic update script). Anyway, this should find all hashes that didn't get updated or did change (note: using `nix-build -A "$ATTRSET.$SOURCE" --check || nix-build -A "$ATTRSET.$SOURCE"` should also properly work in all cases and be more efficient but it was simply a quick hack and is already fast enough).
