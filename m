From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optimize Nix build CPU utilization with NIX_MAX_CORES
Date: Mon, 11 Oct 2021 19:41:01 +0000
Message-ID: <141266.c940390996@nixpkgs.nixlore.dev>
In-Reply-To: <141266@nixpkgs.nixlore.dev>
References: <141266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141266#issuecomment-940390996
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

im using this script to test the logic
```bash
#!/usr/bin/env bash

# Guess the optimal parallelism using the same formula as Ninja; return nothing
# if it can not be determined.  (Note that "make" ignores "-l" without value.)
guessParallelism() {
    local n
    n=$(getconf _NPROCESSORS_ONLN 2>/dev/null || nproc 2>/dev/null || true)
    #local n=1
    if [ "$n" -ge 1 ]; then
        if [ "$n" -le 2 ]; then
            echo $((n+1))
        else
            echo $((n+2))
        fi
    fi
}

# NIX_MAX_CORES is the optimal load average (when known).
: "${NIX_MAX_CORES=$(guessParallelism)}"

echo $NIX_MAX_CORES

# Normalize the NIX_BUILD_CORES variable. The value might be 0, which
# means that we're supposed to try and auto-detect the number of
# available CPU cores at run-time.

NIX_BUILD_CORES=0
#NIX_BUILD_CORES=1

NIX_BUILD_CORES="${NIX_BUILD_CORES:-1}"
if ((NIX_BUILD_CORES <= 0)); then
  ((NIX_BUILD_CORES = NIX_MAX_CORES <= 0 ? 1 : NIX_MAX_CORES))
fi

echo NIX_MAX_CORES $NIX_MAX_CORES
echo NIX_BUILD_CORES $NIX_BUILD_CORES
```
