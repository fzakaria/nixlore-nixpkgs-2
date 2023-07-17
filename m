From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nodejs: fix cross-compilation from aarch64-linux to x86_64-linux
Date: Mon, 17 Jul 2023 13:53:54 +0000
Message-ID: <238377.rc1265399070@nixpkgs.nixlore.dev>
In-Reply-To: <238377.rc1264760224@nixpkgs.nixlore.dev>
References: <238377@nixpkgs.nixlore.dev> <238377.rc1264760224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238377#discussion_r1265399070
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -50,9 +52,10 @@ let
>  
>      CC_host = "cc";
>      CXX_host = "c++";
> -    depsBuildBuild = [ buildPackages.stdenv.cc openssl libuv zlib ];
> +    depsBuildBuild = [ buildPackages.stdenv.cc openssl libuv zlib icu ];
>  
>      buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ApplicationServices ]
> +      ++ lib.optional isCross runtimeShellPackage # for patchShebangs

Yes, bash/sh. I think it should be possible to remove bash/sh dependency since all scripts seem to be simple wrappers that invoke node on the corresponding JS script. I’ve tried that, but IIRC some other packages use node-gyp shell script wrapper and I didn’t investigate failures.

`rg --sort path /nix/store`
```
include/node/config.gypi
2:{ 'target_defaults': {'cflags': [], 'default_configuration': 'Release', 'defines': ['NODE_OPENSSL_CONF_NAME=nodejs_conf', 'ICU_NO_USER_DATA_OVERRIDE'], 'include_dirs': ['/nix/store/v1ivffsk8kcnzmkanf1hdw8jdhf8cnni-zlib-1.2.13-dev/include', '/nix/store/16f23j7k72rdjji6g0106h2ss1ghx3ys-libuv-1.45.0-dev/include', '/nix/store/xsc0lsv634lv5zk9dfdfaysv3x79y52r-openssl-3.0.9-dev/include', '/nix/store/viagaap65dxbijv0pahim3dkzkakhlpa-icu4c-73.1-dev/include'], 'libraries': ['-L/nix/store/lxgxpd3yl9y8mwkqs905lms4vzwca3hy-zlib-1.2.13/lib', '-lz', '-L/nix/store/0m9z7g2f5y42w19jxykw9rhmaqg25arj-libuv-1.45.0/lib', '-luv', '-L/nix/store/xim52l8jwiasmmalsnwcy51f3l77cggm-openssl-3.0.9/lib', '-lcrypto', '-lssl', '-L/nix/store/h79hac9j683jcm3q0fky6kbj4flnivbh-icu4c-73.1/lib', '-licui18n', '-licuuc', '-licudata']},
337:                 'node_prefix': '/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0',

lib/node_modules/corepack/dist/corepack.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/corepack/dist/npm.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/corepack/dist/npx.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/corepack/dist/pnpm.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/corepack/dist/pnpx.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/corepack/dist/yarn.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/corepack/dist/yarnpkg.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/corepack/shims/corepack
1:#!/nix/store/vaibdw2zi029qw0mqxcbhg1zhzbvwxcv-bash-5.2-p15/bin/sh

lib/node_modules/corepack/shims/npm
1:#!/nix/store/vaibdw2zi029qw0mqxcbhg1zhzbvwxcv-bash-5.2-p15/bin/sh

lib/node_modules/corepack/shims/npx
1:#!/nix/store/vaibdw2zi029qw0mqxcbhg1zhzbvwxcv-bash-5.2-p15/bin/sh

lib/node_modules/corepack/shims/pnpm
1:#!/nix/store/vaibdw2zi029qw0mqxcbhg1zhzbvwxcv-bash-5.2-p15/bin/sh

lib/node_modules/corepack/shims/pnpx
1:#!/nix/store/vaibdw2zi029qw0mqxcbhg1zhzbvwxcv-bash-5.2-p15/bin/sh

lib/node_modules/corepack/shims/yarn
1:#!/nix/store/vaibdw2zi029qw0mqxcbhg1zhzbvwxcv-bash-5.2-p15/bin/sh

lib/node_modules/corepack/shims/yarnpkg
1:#!/nix/store/vaibdw2zi029qw0mqxcbhg1zhzbvwxcv-bash-5.2-p15/bin/sh

lib/node_modules/npm/bin/node-gyp-bin/node-gyp
1:#!/nix/store/vaibdw2zi029qw0mqxcbhg1zhzbvwxcv-bash-5.2-p15/bin/sh

lib/node_modules/npm/bin/npm
1:#!/nix/store/vaibdw2zi029qw0mqxcbhg1zhzbvwxcv-bash-5.2-p15/bin/bash

lib/node_modules/npm/bin/npm-cli.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/npm/bin/npx
1:#!/nix/store/vaibdw2zi029qw0mqxcbhg1zhzbvwxcv-bash-5.2-p15/bin/bash

lib/node_modules/npm/bin/npx-cli.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/npm/lib/utils/completion.sh
1:#!/nix/store/vaibdw2zi029qw0mqxcbhg1zhzbvwxcv-bash-5.2-p15/bin/bash

lib/node_modules/npm/node_modules/@npmcli/arborist/bin/index.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/npm/node_modules/@npmcli/run-script/lib/node-gyp-bin/node-gyp
1:#!/nix/store/vaibdw2zi029qw0mqxcbhg1zhzbvwxcv-bash-5.2-p15/bin/sh

lib/node_modules/npm/node_modules/color-support/bin.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/npm/node_modules/cssesc/bin/cssesc
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/npm/node_modules/mkdirp/bin/cmd.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/npm/node_modules/node-gyp/gyp/gyp
1:#!/nix/store/vaibdw2zi029qw0mqxcbhg1zhzbvwxcv-bash-5.2-p15/bin/sh

lib/node_modules/npm/node_modules/node-gyp/gyp/tools/emacs/run-unit-tests.sh
1:#!/nix/store/vaibdw2zi029qw0mqxcbhg1zhzbvwxcv-bash-5.2-p15/bin/sh

lib/node_modules/npm/node_modules/node-gyp/node_modules/nopt/bin/nopt.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/npm/node_modules/node-gyp/node_modules/which/bin/node-which
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/npm/node_modules/nopt/bin/nopt.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/npm/node_modules/pacote/lib/bin.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/npm/node_modules/qrcode-terminal/bin/qrcode-terminal.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/npm/node_modules/rimraf/bin.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/npm/node_modules/semver/bin/semver.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/npm/node_modules/sigstore/bin/sigstore.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node

lib/node_modules/npm/node_modules/which/bin/which.js
1:#!/nix/store/yfhrwc6ycmw0p3cvqiafa07hiwhk5r34-nodejs-18.16.0/bin/node
```
Also `HOST_PATH` in stdenv.mkDerivation is empty when cross-compiling (without `buildInputs`) but contains implicit coreutils, bash and other stuff when `hostPlatform == buildPlatform`. Not sure if this is intended behavior 🤷

nix repl
```
nix-repl> :lf nixpkgs
Added 15 variables.

nix-repl> pkgs = legacyPackages.aarch64-linux                                                                                 

nix-repl> :b pkgs.stdenv.mkDerivation { name = "host-path-test"; dontUnpack = true; buildPhase = ''echo "$HOST_PATH" >$out''; }               
This derivation produced the following outputs:
  out -> /nix/store/jfpw8wks0hvg29q58lag0qb4kli5hhly-host-path-test

nix-repl> :b pkgs.pkgsCross.gnu64.stdenv.mkDerivation { name = "host-path-test"; dontUnpack = true; buildPhase = ''echo "$HOST_PATH" >$out''; }
This derivation produced the following outputs:
  out -> /nix/store/pkv7qzhqa3hlihir0953ny9i2j2rlf95-host-path-test-x86_64-unknown-linux-gnu
```
```
$ cat /nix/store/pkv7qzhqa3hlihir0953ny9i2j2rlf95-host-path-test-x86_64-unknown-linux-gnu

```
```
$ cat /nix/store/jfpw8wks0hvg29q58lag0qb4kli5hhly-host-path-test
/nix/store/byq3ks65m9jqphakh0jzi5h04yzsqf7z-coreutils-9.3/bin:/nix/store/wvg3cf496k2rhf2frdfd6bvm784jwa2n-findutils-4.9.0/bin:/nix/store/9n63s2lqlm1v1cbkqv108j31046n3fcp-diffutils-3.9/bin:/nix/store/wx9754az7jmlpaxi18j20487rgnnkhp0-gnused-4.9/bin:/nix/store/ayrji21l8l81pbp10hvblmr5qfi7misd-gnugrep-3.11/bin:/nix/store/dk1xnnivfc6pym4vbisv0ziirp5046qk-gawk-5.2.1/bin:/nix/store/8xbacsmq1qp83jc0g8rvdp01i75l6746-gnutar-1.34/bin:/nix/store/jj337n9qh78bhr6gibfm6f7g9ijizfn7-gzip-1.12/bin:/nix/store/px51bn42hqy3lvs0gkpgrmyrqivmvnaq-bzip2-1.0.8-bin/bin:/nix/store/825wqd0ijshgkbizbw0p4mzj9cq2kghn-gnumake-4.4.1/bin:/nix/store/00hk8lgipwa6rkqj9p458g12923wl7cn-bash-5.2-p15/bin:/nix/store/d1gb4zvw69c8g06gs7bk3wsldnj926dl-patch-2.7.6/bin:/nix/store/x7l97mfjymhagqfgf4pjmpmalx3kng69-xz-5.4.3-bin/bin:/nix/store/6nibn455hb65h82q4cc3cla0h2v4v0c2-file-5.44/bin
```
