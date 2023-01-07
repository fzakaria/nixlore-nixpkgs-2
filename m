From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aarch64: enable rebootstrap, upgrade to gcc11
Date: Sat, 07 Jan 2023 20:55:53 +0000
Message-ID: <209462.c1374609543@nixpkgs.nixlore.dev>
In-Reply-To: <209462@nixpkgs.nixlore.dev>
References: <209462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209462#issuecomment-1374609543
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**I would like to emphasize that the point of this PR is avoiding technical debt in `stdenv`.  The fact that it saves rebuilds in some situations is just an added bonus.**

Latest push has the same number of `gcc` rebuilds as #209063 on aarch64 with stale `bootstrap-tools.xz`.  This has **two fewer `gcc` rebuilds on all other platforms**, as well as on aarch64 after the `bootstrap-tools` is updated and `rebootstrap` switched back off for `isAarch64`.

The script at the end of this comment is useful for comparisons.  Whatever arguments you pass to it, it will pass on to `nix-instantiate`.

For example, to see the rebuilds that this PR avoids on every platform except aarch64:
```
#!/usr/bin/env bash
set -euo pipefail

BASELINE_COMMIT=4acd5a978ba5047d6a638e310753ae2cf650c439
REBOOTSTRAP_COMMIT=77c21730c6ce6a0476803978c3e3781112b850e5 # PR209601
STAGE5GCC_COMMIT=6e67eab46ff503bbb99bf51801dd0cd9c4027ae8   # PR209063

find_builds() {
    DRV=$(nix-instantiate $@)
    echo $DRV > /dev/stderr
    nix-store --query --graph $DRV \
        | grep -P " -> " \
        | awk '{print $3}' \
        | sort -u \
        | sed 's/"[0-9a-z]\{32\}-/"/g' \
        | sed 's/^"//g' \
        | sed 's/"$//g' \
        | grep -ve "-wrapper-.*.drv$" \
        | grep -ve "nuke-references.drv$" \
        | grep -ve "^bootstrap-stage.*-stdenv-linux.drv$" \
        | grep -ve "\.patch\.drv$" \
        | grep -ve "hook.drv$" \
        | grep -ve "tar.xz.drv$" \
        | grep -ve "tar.gz.drv$" \
        | grep -ve "^busybox.drv$" \
        | grep -ve "^expand-response-params.drv$" \
        | grep -ve "bootstrap-tools.drv$" \
        | grep -ve "^bootstrap-stage0-" \
        | grep -ve "^linux-headers-" \
        | grep -ve "^python-setup-hook.sh.drv$" \
        | grep -ve "^stdenv-linux.drv$" \
        | grep -ve "^gnu-config" \
        | grep -ve "-patchelfed-" \
        | grep -ve "^mirrors-list.drv$" \
        | sort
}

git switch --detach ${BASELINE_COMMIT}; find_builds $@ > baseline-builds.txt
git switch --detach ${REBOOTSTRAP_COMMIT}; find_builds $@ > rebootstrap-builds.txt
git switch --detach ${STAGE5GCC_COMMIT}; find_builds $@ > stage5gcc-builds.txt

set +e
diff -u baseline-builds.txt rebootstrap-builds.txt | grep ^+ > rebootstrap-added-builds.txt
diff -u baseline-builds.txt stage5gcc-builds.txt | grep ^+ > stage5gcc-added-builds.txt
set -e

#git switch pr/aarch64/gcc11
colordiff -U0 stage5gcc-builds.txt rebootstrap-builds.txt | grep -v \@\@
```
