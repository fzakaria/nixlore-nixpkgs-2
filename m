From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.74.0 -> 7.75.0
Date: Thu, 04 Feb 2021 14:29:00 +0000
Message-ID: <111871.c773351871@nixpkgs.nixlore.dev>
In-Reply-To: <111871@nixpkgs.nixlore.dev>
References: <111871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111871#issuecomment-773351871
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With curl version `7.75.0 ` error build `nix`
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
    ++ nix-store -r /build/nix-test/store/s8zspk32gvv0sw2vcs48nscjvkkzhh04-dependencies.drv
    these derivations will be built:
      /build/nix-test/store/f8jd9vndv16ngrj4wapwr61md0yg1hgg-dependencies-input-1.drv
      /build/nix-test/store/qjp1s1cfawr88q8dh63p4agqfdlbl4iw-dependencies-input-2.drv
      /build/nix-test/store/s8zspk32gvv0sw2vcs48nscjvkkzhh04-dependencies.drv
    building '/build/nix-test/store/f8jd9vndv16ngrj4wapwr61md0yg1hgg-dependencies-input-1.drv'...
    building '/build/nix-test/store/qjp1s1cfawr88q8dh63p4agqfdlbl4iw-dependencies-input-2.drv'...
    building '/build/nix-test/store/s8zspk32gvv0sw2vcs48nscjvkkzhh04-dependencies.drv'...
    FOO
    warning: you did not specify '--add-root'; the result might be removed by the garbage collector
    + nix copy --to 'file:///build/nix-test/foo?compression=bzip2' /build/nix-test/store/ssw9s25nmxk80c2r6k729xjxz1r7p1g1-dependencies
    warning: you don't have Internet access; disabling some network-dependent features
    + rm -rf /build/nix-test/nixexprs
    + mkdir -p /build/nix-test/nixexprs
    + cp config.nix dependencies.nix dependencies.builder0.sh dependencies.builder1.sh dependencies.builder2.sh /build/nix-test/nixexprs/
    + ln -s dependencies.nix /build/nix-test/nixexprs/default.nix
    + cd /build/nix-test
    + tar cvf - nixexprs
    + bzip2
    nixexprs/
    nixexprs/default.nix
    nixexprs/dependencies.builder2.sh
    nixexprs/dependencies.builder1.sh
    nixexprs/dependencies.builder0.sh
    nixexprs/dependencies.nix
    nixexprs/config.nix
    + nix-channel --add file:///build/nix-test/foo
    + nix-channel --update
    warning: unable to download 'file:///build/nix-test/foo': Couldn't resume download (36); retrying in 314 ms
    warning: unable to download 'file:///build/nix-test/foo': Couldn't resume download (36); retrying in 536 ms
    warning: unable to download 'file:///build/nix-test/foo': Couldn't resume download (36); retrying in 1030 ms
    warning: unable to download 'file:///build/nix-test/foo': Couldn't resume download (36); retrying in 2099 ms
    error: unable to download 'file:///build/nix-test/foo': Couldn't resume download (36)
running test tests/multiple-outputs.sh... [PASS]

```
