From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php build with cliSupport = false fails
Date: Mon, 07 Sep 2020 17:59:09 +0000
Message-ID: <97382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97382
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

trying to build only the embedable package of php, with much of everything else disabled. The below command fails. If this build config is not supported it should error out sooner I guess.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -E 'with import <nixpkgs> {}; php.override { cliSupport = false; fpmSupport = false; cgiSupport = false; embedSupport = true; apxs2Support = false; }'`

**Expected behavior**

should work

**Screenshots**
```
 gcc -I. -I/tmp/nix-build-php-readline-7.4.6.drv-0/php-7.4.6/ext/readline -DPHP_ATOM_INC -I/tmp/nix-build-php-readline-7.4.6.drv-0/php-7.4.6/ext/readline/include -I/tmp/nix-build-php-readline-7.4.6.drv-0/php-7.4.6/ext/readline/main -I/tmp/nix-build-php-readline-7.4.6.drv-0/php-7.4.6/ext/readline -I/nix/store/k9z859vba2fnisz82914qn4xvykgcdlq-php-7.4.6-dev/include/php -I/nix/store/k9z859vba2fnisz82914qn4xvykgcdlq-php-7.4.6-dev/include/php/main -I/nix/store/k9z859vba2fnisz82914qn4xvykgcdlq-php-7.4.6-dev/include/php/TSRM -I/nix/store/k9z859vba2fnisz82914qn4xvykgcdlq-php-7.4.6-dev/include/php/Zend -I/nix/store/k9z859vba2fnisz82914qn4xvykgcdlq-php-7.4.6-dev/include/php/ext -I/nix/store/k9z859vba2fnisz82914qn4xvykgcdlq-php-7.4.6-dev/include/php/ext/date/lib -I/nix/store/9j1q5brzdngc934s10di0ixdc35d1nwn-libedit-20191231-3.1-dev/include -I/nix/store/9j1q5brzdngc934s10di0ixdc35d1nwn-libedit-20191231-3.1-dev/include/editline -DHAVE_CONFIG_H -g -O2 -c /tmp/nix-build-php-readline-7.4.6.drv-0/php-7.4.6/ext/readline/readline.c  -fPIC -DPIC -o .libs/readline.o
/tmp/nix-build-php-readline-7.4.6.drv-0/php-7.4.6/ext/readline/readline_cli.c:62:10: fatal error: sapi/cli/cli.h: No such file or directory
   62 | #include "sapi/cli/cli.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:194: readline_cli.lo] Error 1
make: *** Waiting for unfinished jobs....
builder for '/nix/store/nn564pmiga2xj15b6g2z7p3v0rdpbixg-php-readline-7.4.6.drv' failed with exit code 2
cannot build derivation '/nix/store/nrn4bzp0zkpkrdc43lwsqyvqv2sm849d-php.ini.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dhr74g67z78x08vki4m4ms4p2inpxh1d-php-with-extensions-7.4.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dhr74g67z78x08vki4m4ms4p2inpxh1d-php-with-extensions-7.4.6.drv' failed
```
**Metadata**

Maintainer information:
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.7-arch1-1, Alpine Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixpkgs-20.09pre228453.dcb64ea42e6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97382
