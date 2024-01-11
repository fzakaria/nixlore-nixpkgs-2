From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bazel-watcher
Date: Thu, 11 Jan 2024 16:17:41 +0000
Message-ID: <253706.c1887507980@nixpkgs.nixlore.dev>
In-Reply-To: <253706@nixpkgs.nixlore.dev>
References: <253706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253706#issuecomment-1887507980
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected this to the following commit: 1bb67a90bad7

with this bisect script:

```
#!/usr/bin/env bash

set -euf -o pipefail

set -x

git checkout -- pkgs/development/tools/bazel-watcher/

{ 
    nix build -L --impure --expr 'let pkgs = import ./.{}; in pkgs.bazel-watcher.deps.overrideAttrs (x: y: { outputHash="";}) ' 2>&1 \
    || true; 
} | tee build.log
cp build.log ..

if grep -q -e 'error: hash mismatch in fixed-output derivation.*bazel-watcher-.*-deps.tar.gz.drv'"'"':' build.log; then
    echo "SUCCESS: fixed-output derivation mismatch for dependencies -- fetching dependencies worked."
    exit 0
fi

if grep -q -e 'error: builder for .*bazel-watcher-.*-deps.tar.gz.drv'"'"' failed' build.log; then
    echo "FAILURE"
    exit 1
fi

echo "SKIP"
exit 125
```

Unfortunately, it is a huge merge.
