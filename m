From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 21.11: perlPackages.CompressRawZlib fails to build
Date: Sat, 02 Apr 2022 23:17:54 +0000
Message-ID: <166981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166981
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since a `nix-channel --update`, perlPackages.CompressRawZlib fails to build. I think this is required by libreoffice.

### Steps To Reproduce
```console
$ nix-build '<nixpkgs>' -A perlPackages.CompressRawZlib
these derivations will be built:
  /nix/store/pvm4p451dvfy06qdps8v9bd0pcnrqjqb-perl5.34.0-Compress-Raw-Zlib-2.101.drv
building '/nix/store/pvm4p451dvfy06qdps8v9bd0pcnrqjqb-perl5.34.0-Compress-Raw-Zlib-2.101.drv'...
unpacking sources
unpacking source archive /nix/store/vz6jq6hphynix8y1y31m707hmrp05jia-Compress-Raw-Zlib-2.101.tar.gz
source root is Compress-Raw-Zlib-2.101
setting SOURCE_DATE_EPOCH to timestamp 1613828986 of file Compress-Raw-Zlib-2.101/META.yml
patching sources
configuring
patching ./Makefile.PL...
patching ./examples/filtinf...
patching ./examples/filtdef...
Parsing config.in...
Auto Detect Gzip OS Code..
Setting Gzip OS Code to 3 [Unix/Default]
Looks Good.
Up/Downgrade not needed.
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for Compress::Raw::Zlib
Writing MYMETA.yml and MYMETA.json
no configure script, doing nothing
building
build flags: SHELL=/nix/store/dznl6xxx7bp9xynmsbrjjba9x726m3f9-bash-5.1-p8/bin/bash
cp lib/Compress/Raw/Zlib.pm blib/lib/Compress/Raw/Zlib.pm
Running Mkbootstrap for Zlib ()
chmod 644 "Zlib.bs"
"/nix/store/yws26zrhcm0sfb6766fpbr1zlk497w3d-perl-5.34.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- Zlib.bs blib/arch/auto/Compress/Raw/Zlib/Zlib.bs 644
"/nix/store/yws26zrhcm0sfb6766fpbr1zlk497w3d-perl-5.34.0/bin/perl" "/nix/store/yws26zrhcm0sfb6766fpbr1zlk497w3d-perl-5.34.0/lib/perl5/5.34.0/ExtUtils/xsubpp"  -typemap '/nix/store/yws26zrhcm0sfb6766fpbr1zlk497w3d-perl-5.34.0/lib/perl5/5.34.0/ExtUtils/typemap' -typemap '/build/Compress-Raw-Zlib-2.101/typemap'  Zlib.xs > Zlib.xsc
mv Zlib.xsc Zlib.c
cc -c  -I/nix/store/s8dchzan4ghjkqrgbdsnhwc36imak1d2-zlib-1.2.12-dev/include -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -O2   -DVERSION=\"2.101\" -DXS_VERSION=\"2.101\" -fPIC "-I/nix/store/yws26zrhcm0sfb6766fpbr1zlk497w3d-perl-5.34.0/lib/perl5/5.34.0/x86_64-linux-thread-multi/CORE"  -DNO_VIZ -DZ_SOLO   -DGZIP_OS_CODE=3 -DUSE_PPPORT_H Zlib.c
rm -f blib/arch/auto/Compress/Raw/Zlib/Zlib.so
LD_RUN_PATH="/nix/store/9vdc8d0gfmjzb0bqp7xyzjba69azqs9b-zlib-1.2.12/lib" cc  -shared -O2 -L/nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib -fstack-protector-strong  Zlib.o  -o blib/arch/auto/Compress/Raw/Zlib/Zlib.so  \
   -L/nix/store/9vdc8d0gfmjzb0bqp7xyzjba69azqs9b-zlib-1.2.12/lib -lz   \

chmod 755 blib/arch/auto/Compress/Raw/Zlib/Zlib.so
Manifying 1 pod document
running tests
check flags: SHELL=/nix/store/dznl6xxx7bp9xynmsbrjjba9x726m3f9-bash-5.1-p8/bin/bash VERBOSE=y test
"/nix/store/yws26zrhcm0sfb6766fpbr1zlk497w3d-perl-5.34.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- Zlib.bs blib/arch/auto/Compress/Raw/Zlib/Zlib.bs 644
PERL_DL_NONLAZY=1 "/nix/store/yws26zrhcm0sfb6766fpbr1zlk497w3d-perl-5.34.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/000prereq.t ...... # Running Perl version  5.034000
t/000prereq.t ...... ok
t/01version.t ...... ok
t/02zlib.t ......... 2/349
#     Failed test (t/02zlib.t at line 493)
#          got: 1
#     expected: -3

#     Failed test (t/02zlib.t at line 517)
#          got: 1
#     expected: -3
# Looks like you failed 2 tests of 349.
t/02zlib.t ......... Dubious, test returned 2 (wstat 512, 0x200)
Failed 2/349 subtests
t/07bufsize.t ...... skipped: Lengthy Tests Disabled
t/09limitoutput.t .. ok
t/18lvalue.t ....... ok
t/19nonpv.t ........ ok
t/99pod.t .......... skipped: Test::Pod 1.00 required for testing POD
t/meta-json.t ...... skipped: Test::CPAN::Meta::JSON required for testing META.json
t/meta-yaml.t ...... skipped: Test::CPAN::Meta required for testing META.yml

Test Summary Report
-------------------
t/02zlib.t       (Wstat: 512 Tests: 349 Failed: 2)
  Failed tests:  126, 134
  Non-zero exit status: 2
Files=10, Tests=507,  1 wallclock secs ( 0.05 usr  0.01 sys +  0.41 cusr  0.03 csys =  0.50 CPU)
Result: FAIL
Failed 1/10 test programs. 2/507 subtests failed.
make: *** [Makefile:1053: test_dynamic] Error 255
builder for '/nix/store/pvm4p451dvfy06qdps8v9bd0pcnrqjqb-perl5.34.0-Compress-Raw-Zlib-2.101.drv' failed with exit code 2
error: build of '/nix/store/pvm4p451dvfy06qdps8v9bd0pcnrqjqb-perl5.34.0-Compress-Raw-Zlib-2.101.drv' failed
```
### Expected behavior
the package should build

### Additional context
I'm reasonably confident I have no overlays that could be affecting this; examining `nix show-derivation /nix/store/pvm4p451dvfy06qdps8v9bd0pcnrqjqb-perl5.34.0-Compress-Raw-Zlib-2.101.drv` shows that the only things in inputDrvs are stdenv, perl, zlib, and bash, none of which I have overlays for.

### Notify maintainers

@jonringer, since you have the most recent commit to pkgs/development/perl-modules

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.29, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(ash): `"home-manager-21.11, nixos-unstable-22.05pre365028.710fed5a248"`
 - channels(root): `"nixos-21.11.336792.6f88260faaa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166981
