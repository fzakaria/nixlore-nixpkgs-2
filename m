From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutar: make reproducible by default
Date: Mon, 23 Oct 2023 21:05:52 +0000
Message-ID: <107251.c1776020867@nixpkgs.nixlore.dev>
In-Reply-To: <107251@nixpkgs.nixlore.dev>
References: <107251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107251#issuecomment-1776020867
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

err from nix tests
```
ran test tests/tarball.sh... [FAIL]
    +++(/build/source/tests/common/vars-and-functions.sh:274) trap onError ERR
    ++(common.sh:8) [[ -n '' ]]
    +(tarball.sh:3) clearStore
    +(/build/source/tests/common/vars-and-functions.sh:74) echo 'clearing store...'
    clearing store...
    +(/build/source/tests/common/vars-and-functions.sh:75) chmod -R +w /build/nix-test/tests/tarball/store
    +(/build/source/tests/common/vars-and-functions.sh:76) rm -rf /build/nix-test/tests/tarball/store
    +(/build/source/tests/common/vars-and-functions.sh:77) mkdir /build/nix-test/tests/tarball/store
    +(/build/source/tests/common/vars-and-functions.sh:78) rm -rf /build/nix-test/tests/tarball/var/nix
    +(/build/source/tests/common/vars-and-functions.sh:79) mkdir /build/nix-test/tests/tarball/var/nix
    +(/build/source/tests/common/vars-and-functions.sh:80) clearProfiles
    +(/build/source/tests/common/vars-and-functions.sh:69) profiles=/build/nix-test/tests/tarball/test-home/.local/state/nix/profiles
    +(/build/source/tests/common/vars-and-functions.sh:70) rm -rf /build/nix-test/tests/tarball/test-home/.local/state/nix/profiles
    +(tarball.sh:5) rm -rf /build/nix-test/tests/tarball/test-home
    +(tarball.sh:7) tarroot=/build/nix-test/tests/tarball/tarball
    +(tarball.sh:8) rm -rf /build/nix-test/tests/tarball/tarball
    +(tarball.sh:9) mkdir -p /build/nix-test/tests/tarball/tarball
    +(tarball.sh:10) cp dependencies.nix /build/nix-test/tests/tarball/tarball/default.nix
    +(tarball.sh:11) cp config.nix dependencies.builder0.sh /build/nix-test/tests/tarball/tarball/
    +(tarball.sh:12) touch -d @1000000000 /build/nix-test/tests/tarball/tarball /build/nix-test/tests/tarball/tarball/config.nix /build/nix-test/tests/tarball/tarball/default.nix /build/nix-test/tests/tarball/tarball/dependencies.builder0.sh
    ++(tarball.sh:14) nix hash path /build/nix-test/tests/tarball/tarball
    warning: you don't have Internet access; disabling some network-dependent features
    +(tarball.sh:14) hash=sha256-zts680B4zdz/FcIC8nqXF6PmdshWUguYowsFKN0MydM=
    +(tarball.sh:57) test_tarball '' cat
    +(tarball.sh:17) local ext=
    +(tarball.sh:18) local compressor=cat
    +(tarball.sh:20) tarball=/build/nix-test/tests/tarball/tarball.tar
    +(tarball.sh:21) cd /build/nix-test/tests/tarball
    +(tarball.sh:21) tar cf - tarball
    +(tarball.sh:21) cat
    +(tarball.sh:23) nix-env -f file:///build/nix-test/tests/tarball/tarball.tar -qa --out-path
    +(tarball.sh:23) grepQuiet dependencies
    +(/build/source/tests/common/vars-and-functions.sh:266) grep dependencies
    +(tarball.sh:25) nix-build -o /build/nix-test/tests/tarball/result file:///build/nix-test/tests/tarball/tarball.tar
    these 5 derivations will be built:
      /build/nix-test/tests/tarball/store/0jni3i6ggyk6v3wh4sxs35n8frdlb3gj-dependencies-input-0.drv
      /build/nix-test/tests/tarball/store/9miqaqdpf1n4y7r5nc51f6d9vy2hivjk-dependencies-input-2.drv
      /build/nix-test/tests/tarball/store/hdqdzcdkwyfmaqw4pg01srm5my2asvly-fod-input.drv
      /build/nix-test/tests/tarball/store/zmrcfv242amjn4fskhjc0i497dcg45k4-dependencies-input-1.drv
      /build/nix-test/tests/tarball/store/a5yizcr8d1i6g0mlkcwp3j2r33xchnp4-dependencies-top.drv
    building '/build/nix-test/tests/tarball/store/0jni3i6ggyk6v3wh4sxs35n8frdlb3gj-dependencies-input-0.drv'...
    building '/build/nix-test/tests/tarball/store/zmrcfv242amjn4fskhjc0i497dcg45k4-dependencies-input-1.drv'...
    building '/build/nix-test/tests/tarball/store/9miqaqdpf1n4y7r5nc51f6d9vy2hivjk-dependencies-input-2.drv'...
    building '/build/nix-test/tests/tarball/store/hdqdzcdkwyfmaqw4pg01srm5my2asvly-fod-input.drv'...
    
    building '/build/nix-test/tests/tarball/store/a5yizcr8d1i6g0mlkcwp3j2r33xchnp4-dependencies-top.drv'...
    FOO
    /build/nix-test/tests/tarball/store/j6zxi4kfh87y05pqmr4v12gjxp66bqcb-dependencies-top
    +(tarball.sh:27) nix-build -o /build/nix-test/tests/tarball/result '<foo>' -I foo=file:///build/nix-test/tests/tarball/tarball.tar
    /build/nix-test/tests/tarball/store/j6zxi4kfh87y05pqmr4v12gjxp66bqcb-dependencies-top
    +(tarball.sh:29) nix-build -o /build/nix-test/tests/tarball/result -E 'import (fetchTarball file:///build/nix-test/tests/tarball/tarball.tar)'
    /build/nix-test/tests/tarball/store/j6zxi4kfh87y05pqmr4v12gjxp66bqcb-dependencies-top
    +(tarball.sh:31) nix-build -o /build/nix-test/tests/tarball/result -E 'import (fetchTarball { url = file:///does-not-exist/must-remain-unused//build/nix-test/tests/tarball/tarball.tar; sha256 = "sha256-zts680B4zdz/FcIC8nqXF6PmdshWUguYowsFKN0MydM="; })'
    /build/nix-test/tests/tarball/store/j6zxi4kfh87y05pqmr4v12gjxp66bqcb-dependencies-top
    +(tarball.sh:33) nix-build -o /build/nix-test/tests/tarball/result -E 'import (fetchTree file:///build/nix-test/tests/tarball/tarball.tar)'
    /build/nix-test/tests/tarball/store/j6zxi4kfh87y05pqmr4v12gjxp66bqcb-dependencies-top
    +(tarball.sh:34) nix-build -o /build/nix-test/tests/tarball/result -E 'import (fetchTree { type = "tarball"; url = file:///build/nix-test/tests/tarball/tarball.tar; })'
    /build/nix-test/tests/tarball/store/j6zxi4kfh87y05pqmr4v12gjxp66bqcb-dependencies-top
    +(tarball.sh:35) nix-build -o /build/nix-test/tests/tarball/result -E 'import (fetchTree { type = "tarball"; url = file:///build/nix-test/tests/tarball/tarball.tar; narHash = "sha256-zts680B4zdz/FcIC8nqXF6PmdshWUguYowsFKN0MydM="; })'
    /build/nix-test/tests/tarball/store/j6zxi4kfh87y05pqmr4v12gjxp66bqcb-dependencies-top
    +(tarball.sh:37) nix-build -o /build/nix-test/tests/tarball/result -E 'import (fetchTree { type = "tarball"; url = file:///does-not-exist/must-remain-unused//build/nix-test/tests/tarball/tarball.tar; narHash = "sha256-zts680B4zdz/FcIC8nqXF6PmdshWUguYowsFKN0MydM="; })'
    /build/nix-test/tests/tarball/store/j6zxi4kfh87y05pqmr4v12gjxp66bqcb-dependencies-top
    +(tarball.sh:38) expectStderr 102 nix-build -o /build/nix-test/tests/tarball/result -E 'import (fetchTree { type = "tarball"; url = file:///build/nix-test/tests/tarball/tarball.tar; narHash = "sha256-xdKv2pq/IiwLSnBBJXW8hNowI4MrdZfW+SYqDQs7Tzc="; })'
    +(/build/source/tests/common/vars-and-functions.sh:207) local expected res
    +(/build/source/tests/common/vars-and-functions.sh:208) expected=102
    +(/build/source/tests/common/vars-and-functions.sh:209) shift
    +(/build/source/tests/common/vars-and-functions.sh:210) nix-build -o /build/nix-test/tests/tarball/result -E 'import (fetchTree { type = "tarball"; url = file:///build/nix-test/tests/tarball/tarball.tar; narHash = "sha256-xdKv2pq/IiwLSnBBJXW8hNowI4MrdZfW+SYqDQs7Tzc="; })'
    +(tarball.sh:38) grep 'NAR hash mismatch in input'
    +(/build/source/tests/common/vars-and-functions.sh:210) res=102
    +(/build/source/tests/common/vars-and-functions.sh:211) [[ 102 -ne 102 ]]
    +(/build/source/tests/common/vars-and-functions.sh:215) return 0
           error: NAR hash mismatch in input 'file:///build/nix-test/tests/tarball/tarball.tar?narHash=sha256-xdKv2pq/IiwLSnBBJXW8hNowI4MrdZfW%2BSYqDQs7Tzc%3D' (/build/nix-test/tests/tarball/store/w5lmk41jdgih3ag0fm4sbgdgsswgxpz1-source), expected 'sha256-xdKv2pq/IiwLSnBBJXW8hNowI4MrdZfW+SYqDQs7Tzc=', got 'sha256-zts680B4zdz/FcIC8nqXF6PmdshWUguYowsFKN0MydM='
    ++(tarball.sh:40) nix eval --impure --expr '(fetchTree file:///build/nix-test/tests/tarball/tarball.tar).lastModified'
    warning: you don't have Internet access; disabling some network-dependent features
    +(tarball.sh:40) [[ 1689663323 = 1000000000 ]]
make: *** [mk/lib.mk:125: tests/tarball.sh.test] Error 1
make: *** Waiting for unfinished jobs....
```
adding the reproducible flags and updating the `narHash` should fix it https://github.com/NixOS/nix/blob/c7c5d370e0f07cbc985323f30cd99e0bf913f323/tests/functional/tarball.sh#L21
