From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.74.0 -> 7.76.1
Date: Wed, 31 Mar 2021 08:46:27 +0000
Message-ID: <118128.c810893011@nixpkgs.nixlore.dev>
In-Reply-To: <118128@nixpkgs.nixlore.dev>
References: <118128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118128#issuecomment-810893011
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval fails a test in nix, I'll check if I can repro this.

```
running test tests/nix-channel.sh... [FAIL]
    common.sh: line 89: unshare: command not found
    + clearProfiles
    + profiles=/build/nix-test/var/nix/profiles
    + rm -rf /build/nix-test/var/nix/profiles
    + rm -f /build/nix-test/test-home/.nix-channels /build/nix-test/test-home/.nix-profile
    + nix-channel --add http://foo/bar xyzzy
    + nix-channel --list
    + grep -q http://foo/bar
    + nix-channel --remove xyzzy
    building '/build/nix-test/store/b3cfvh7vcfjw6653zd6npy6xx5xz7dnq-user-environment.drv'...
    created 0 symlinks in user environment
    + '[' -e /build/nix-test/test-home/.nix-channels ']'
    ++ cat /build/nix-test/test-home/.nix-channels
    + '[' '' = '' ']'
    + rm -rf /build/nix-test/foo
    + mkdir -p /build/nix-test/foo
    +++ nix-instantiate dependencies.nix
    warning: you did not specify '--add-root'; the result might be removed by the garbage collector
    ++ nix-store -r /build/nix-test/store/cfi0q6hi9l8j39ha1prnlgi29ap7f9r9-dependencies.drv
    these derivations will be built:
      /build/nix-test/store/pfplxfb1nfa318q1bq8xg31cszl85icd-dependencies-input-1.drv
      /build/nix-test/store/s3qkc8nnxrcmgxnnfs6205gnslg3h3d8-dependencies-input-2.drv
      /build/nix-test/store/cfi0q6hi9l8j39ha1prnlgi29ap7f9r9-dependencies.drv
    building '/build/nix-test/store/pfplxfb1nfa318q1bq8xg31cszl85icd-dependencies-input-1.drv'...
    building '/build/nix-test/store/s3qkc8nnxrcmgxnnfs6205gnslg3h3d8-dependencies-input-2.drv'...
    building '/build/nix-test/store/cfi0q6hi9l8j39ha1prnlgi29ap7f9r9-dependencies.drv'...
    FOO
    warning: you did not specify '--add-root'; the result might be removed by the garbage collector
    + nix copy --to 'file:///build/nix-test/foo?compression=bzip2' /build/nix-test/store/4m6nrdsnd0qxaf74yylnxxkk3v0y1rzd-dependencies
    warning: you don't have Internet access; disabling some network-dependent features
    + rm -rf /build/nix-test/nixexprs
    + mkdir -p /build/nix-test/nixexprs
    + cp config.nix dependencies.nix dependencies.builder0.sh dependencies.builder1.sh dependencies.builder2.sh /build/nix-test/nixexprs/
    + ln -s dependencies.nix /build/nix-test/nixexprs/default.nix
    + cd /build/nix-test
    + tar cvf - nixexprs
    + bzip2
    nixexprs/
    nixexprs/dependencies.builder1.sh
    nixexprs/default.nix
    nixexprs/config.nix
    nixexprs/dependencies.builder2.sh
    nixexprs/dependencies.builder0.sh
    nixexprs/dependencies.nix
    + nix-channel --add file:///build/nix-test/foo
    + nix-channel --update
    warning: unable to download 'file:///build/nix-test/foo': Couldn't resume download (36); retrying in 330 ms
    warning: unable to download 'file:///build/nix-test/foo': Couldn't resume download (36); retrying in 508 ms
    warning: unable to download 'file:///build/nix-test/foo': Couldn't resume download (36); retrying in 1364 ms
    warning: unable to download 'file:///build/nix-test/foo': Couldn't resume download (36); retrying in 2795 ms
    error: unable to download 'file:///build/nix-test/foo': Couldn't resume download (36)
```
