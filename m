From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] bash: default to 5
Date: Tue, 03 Aug 2021 02:04:46 +0000
Message-ID: <131681.c891453504@nixpkgs.nixlore.dev>
In-Reply-To: <131681@nixpkgs.nixlore.dev>
References: <131681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131681#issuecomment-891453504
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The next two errors are test errors while building nix.
```
running test tests/user-envs.sh... [FAIL]
    + '[' -z '' ']'
    + clearStore
    + echo 'clearing store...'
    clearing store...
    + chmod -R +w /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store
    + rm -rf /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store
    + mkdir /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store
    + rm -rf /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix
    + mkdir /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix
    + nix-store --init
    + clearProfiles
    + profiles=/private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix/profiles
    + rm -rf /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix/profiles
    + clearProfiles
    + profiles=/private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix/profiles
    + rm -rf /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix/profiles
    ++ nix-env -p /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix/profiles/test -q '*'
    ++ wc -l
    + test 0 -eq 0
    + mkdir -p /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/test-home
    + nix-env --switch-profile /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix/profiles/test
    ++ nix-env -f ./user-envs.nix -qa '*'
    ++ wc -l
    + test 6 -eq 6
    ++ nix-env -f ./user-envs.nix -qa --out-path --no-name '*'
    ++ grep foo-1.0
    + outPath10=/private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store/4rchg0azqmx526arwhv8a7b3817q1c3x-foo-1.0
    ++ nix-env -f ./user-envs.nix -qa --drv-path --no-name '*'
    ++ grep foo-1.0
    + drvPath10=/private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store/sq8ikm091c6jldai40sdp4ax420mab5f-foo-1.0.drv
    + '[' -n /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store/4rchg0azqmx526arwhv8a7b3817q1c3x-foo-1.0 -a -n /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store/sq8ikm091c6jldai40sdp4ax420mab5f-foo-1.0.drv ']'
    + nix-env -f ./user-envs.nix -qa '*' --description
    + grep -q silly
    + rm -rf /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/test-home/.nix-defexpr
    ++ pwd
    + ln -s /private/tmp/nix-build-nix-2.3.14.drv-0/nix-2.3.14/tests/user-envs.nix /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/test-home/.nix-defexpr
    + nix-env -qa '*' --description
    + grep -q silly
    + nix-env -qa '*' --system
    + grep -q x86_64-darwin
    + nix-env -i foo-1.0
    installing 'foo-1.0'
    these derivations will be built:
      /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store/sq8ikm091c6jldai40sdp4ax420mab5f-foo-1.0.drv
    building '/private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store/sq8ikm091c6jldai40sdp4ax420mab5f-foo-1.0.drv'...
    error: unexpected EOF reading a line
```
```
running test tests/fetchurl.sh... [FAIL]
    + clearStore
    + echo 'clearing store...'
    clearing store...
    + chmod -R +w /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store
    + rm -rf /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store
    + mkdir /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store
    + rm -rf /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix
    + mkdir /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix
    + nix-store --init
    + clearProfiles
    + profiles=/private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix/profiles
    + rm -rf /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix/profiles
    ++ nix-hash --flat --type sha256 ./fetchurl.sh
    + hash=9b1d81c5333e8c25296214cbf642e479131b8437f69d6e50cde80029a9e55e84
    +++ pwd
    ++ nix-build '<nix/fetchurl.nix>' --argstr url file:///private/tmp/nix-build-nix-2.3.14.drv-0/nix-2.3.14/tests/fetchurl.sh --argstr sha256 9b1d81c5333e8c25296214cbf642e479131b8437f69d6e50cde80029a9e55e84 --no-out-link --hashed-mirrors ''
    these derivations will be built:
      /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store/jcmp6jplgqc3vdwj1pp3nxs5fj7gvqdk-fetchurl.sh.drv
    building '/private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store/jcmp6jplgqc3vdwj1pp3nxs5fj7gvqdk-fetchurl.sh.drv'...
    + outPath=/private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store/zr0g75mi67dazv4hby9lgj8jk14avh2v-fetchurl.sh
    + cmp /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store/zr0g75mi67dazv4hby9lgj8jk14avh2v-fetchurl.sh fetchurl.sh
    + clearStore
    + echo 'clearing store...'
    clearing store...
    + chmod -R +w /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store
    + rm -rf /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store
    + mkdir /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store
    + rm -rf /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix
    + mkdir /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix
    + nix-store --init
    + clearProfiles
    + profiles=/private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix/profiles
    + rm -rf /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix/profiles
    ++ nix hash-file --type sha512 --base64 ./fetchurl.sh
    + hash=aKjXWoXYIDfLkn4MV1P6FR/rkiXOqps6A4J3cWCYc1G3mgtTbIK5/YY7wXuExg/ltSf8JHlD25wCyovEU6ZI9Q==
    +++ pwd
    ++ nix-build '<nix/fetchurl.nix>' --argstr url file:///private/tmp/nix-build-nix-2.3.14.drv-0/nix-2.3.14/tests/fetchurl.sh --argstr sha512 aKjXWoXYIDfLkn4MV1P6FR/rkiXOqps6A4J3cWCYc1G3mgtTbIK5/YY7wXuExg/ltSf8JHlD25wCyovEU6ZI9Q== --no-out-link --hashed-mirrors ''
    these derivations will be built:
      /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store/v4wknf7v874g819pr9vc20rw5inywb31-fetchurl.sh.drv
    building '/private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store/v4wknf7v874g819pr9vc20rw5inywb31-fetchurl.sh.drv'...
    + outPath=/private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store/qjwwfb7nq62w30pzmiijnl0289jfhnf7-fetchurl.sh
    + cmp /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store/qjwwfb7nq62w30pzmiijnl0289jfhnf7-fetchurl.sh fetchurl.sh
    + clearStore
    + echo 'clearing store...'
    clearing store...
    + chmod -R +w /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store
    + rm -rf /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store
    + mkdir /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store
    + rm -rf /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix
    + mkdir /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix
    + nix-store --init
    + clearProfiles
    + profiles=/private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix/profiles
    + rm -rf /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/var/nix/profiles
    ++ nix hash-file ./fetchurl.sh
    + hash=sha256-mx2BxTM+jCUpYhTL9kLkeRMbhDf2nW5QzegAKanlXoQ=
    + [[ sha256-mx2BxTM+jCUpYhTL9kLkeRMbhDf2nW5QzegAKanlXoQ= =~ ^sha256- ]]
    +++ pwd
    ++ nix-build '<nix/fetchurl.nix>' --argstr url file:///private/tmp/nix-build-nix-2.3.14.drv-0/nix-2.3.14/tests/fetchurl.sh --argstr hash sha256-mx2BxTM+jCUpYhTL9kLkeRMbhDf2nW5QzegAKanlXoQ= --no-out-link --hashed-mirrors ''
    these derivations will be built:
      /private/tmp/nix-build-nix-2.3.14.drv-0/nix-test/store/iwjcbsicdy9zbzr3mli6109c1lzf5zsv-fetchurl.sh.drv
    error: unexpected EOF reading a line
    + outPath=
```
it only took 19h on my machine to build.

Here are the problematic files
https://github.com/NixOS/nix/blob/master/tests/fetchurl.sh
https://github.com/NixOS/nix/blob/master/tests/user-envs.sh

I can't see anything problematic in those files. My initial guess is to try to build with `-vvv` flag. I'm not sure it will be more verbose for nix tests though. I don't know how I would go about changing the nix tests flags to be more verbose to get more output.
