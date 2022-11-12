From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php-fileinfo-8.1.14 fails to build
Date: Sat, 12 Nov 2022 14:26:27 +0000
Message-ID: <200864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200864
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `master`
2. `php-extra-init-8.1.12` + `php-with-extensions-8.1.12` fail to build.

### Build log
```console                                                                                                   
$ nix log /nix/store/jdx5cg0mdz4jip7pjl5vhgc0z6yawx8p-php-fileinfo-8.1.12.drv                                                                                                                  nixcfg 
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/x4054xphg7icqmarw53c8fb0sll8g92a-php-8.1.12.tar.bz2
source root is php-8.1.12
setting SOURCE_DATE_EPOCH to timestamp 1666719000 of file php-8.1.12/win32/wsyslog.c
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "cdToExtensionRootPhase" }
cdToExtensionRootPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
Configuring for:
PHP Api Version:         20210902
Zend Module Api No:      20210902
Zend Extension Api No:   420210902
configure.ac:18: warning: $as_echo is obsolete; use AS_ECHO(["message"]) instead
build/php.m4:2111: PHP_CONFIG_NICE is expanded from...
configure.ac:18: the top level
configure.ac:161: warning: The macro `AC_LANG_C' is obsolete.
configure.ac:161: You should run autoupdate.
./lib/autoconf/c.m4:72: AC_LANG_C is expanded from...
build/libtool.m4:2739: _LT_AC_LANG_C_CONFIG is expanded from...
build/libtool.m4:2738: AC_LIBTOOL_LANG_C_CONFIG is expanded from...
build/libtool.m4:70: AC_LIBTOOL_SETUP is expanded from...
build/libtool.m4:52: _AC_PROG_LIBTOOL is expanded from...
build/libtool.m4:39: AC_PROG_LIBTOOL is expanded from...
configure.ac:161: the top level
configure.ac:161: warning: The macro `AC_LANG_C' is obsolete.
configure.ac:161: You should run autoupdate.
./lib/autoconf/c.m4:72: AC_LANG_C is expanded from...
lib/m4sugar/m4sh.m4:692: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:699: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
build/libtool.m4:561: _LT_AC_LOCK is expanded from...
build/libtool.m4:1185: AC_LIBTOOL_SYS_HARD_LINK_LOCKS is expanded from...
build/libtool.m4:2739: _LT_AC_LANG_C_CONFIG is expanded from...
build/libtool.m4:2738: AC_LIBTOOL_LANG_C_CONFIG is expanded from...
build/libtool.m4:70: AC_LIBTOOL_SETUP is expanded from...
build/libtool.m4:52: _AC_PROG_LIBTOOL is expanded from...
build/libtool.m4:39: AC_PROG_LIBTOOL is expanded from...
configure.ac:161: the top level
configure.ac:161: warning: The macro `AC_TRY_LINK' is obsolete.
configure.ac:161: You should run autoupdate.
./lib/autoconf/general.m4:2920: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:692: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:699: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
build/libtool.m4:561: _LT_AC_LOCK is expanded from...
build/libtool.m4:1185: AC_LIBTOOL_SYS_HARD_LINK_LOCKS is expanded from...
...skipping...
TEST 46/54 [tests/finfo_open_error.phpt]^MPASS Test finfo_open() function : error functionality [tests/finfo_open_error.phpt] 
TEST 47/54 [tests/finfo_open_variation1.phpt]^MPASS Test finfo_open() function : variations in opening [tests/finfo_open_variation1.phpt] 
TEST 48/54 [tests/finfo_phpinfo_basic.phpt]^MPASS Test finfo extension : loading into phpinfo() [tests/finfo_phpinfo_basic.phpt] 
TEST 49/54 [tests/finfo_set_flags_basic-mb.phpt]^MPASS Test finfo_set_flags() function : basic functionality [tests/finfo_set_flags_basic-mb.phpt] 
TEST 50/54 [tests/finfo_set_flags_basic.phpt]^MPASS Test finfo_set_flags() function : basic functionality [tests/finfo_set_flags_basic.phpt] 
TEST 51/54 [tests/finfo_upstream.phpt]^MPASS Fileinfo run upstream tests [tests/finfo_upstream.phpt] 
TEST 52/54 [tests/mime_content_type_001.phpt]^MPASS mime_content_type(): Testing wrong parameters [tests/mime_content_type_001.phpt] 
TEST 53/54 [tests/mime_content_type_002.phpt]^MPASS mime_content_type(): Testing parameter [tests/mime_content_type_002.phpt] 
TEST 54/54 [tests/precedural_finfo_in_method.phpt]^MPASS Using procedural finfo API in a method [tests/precedural_finfo_in_method.phpt] 
=====================================================================
TIME END 2022-11-12 14:19:18

=====================================================================
TEST RESULT SUMMARY
---------------------------------------------------------------------
Exts skipped    :    0
Exts tested     :   12
---------------------------------------------------------------------

Number of tests :   54                49
Tests skipped   :    5 (  9.3%) --------
Tests warned    :    0 (  0.0%) (  0.0%)
Tests failed    :    1 (  1.9%) (  2.0%)
Tests passed    :   48 ( 88.9%) ( 98.0%)
---------------------------------------------------------------------
Time taken      :    1 seconds
=====================================================================

=====================================================================
FAILED TEST SUMMARY
---------------------------------------------------------------------
Bug #68996 (Invalid free of CG(interned_empty_string)) [tests/bug68996.phpt]
=====================================================================

You may have found a problem in PHP.
This report can be automatically sent to the PHP QA team at
http://qa.php.net/reports and http://news.php.net/php.qa.reports
This gives us a better understanding of PHP's behavior.
If you don't want to send the report immediately you can choose
option "s" to save it.  You can then email it to qa-reports@lists.php.net later.
Do you want to send this report now? [Yns]: 
Please enter your email address.
(Your address will be mangled so that it will not go out on any
mailinglist in plain text): 
Warning: fsockopen(): php_network_getaddresses: getaddrinfo for qa.php.net failed: Temporary failure in name resolution in /build/php-8.1.12/ext/fileinfo/run-tests.php on line 1172

Warning: fsockopen(): Unable to connect to qa.php.net:80 (php_network_getaddresses: getaddrinfo for qa.php.net failed: Temporary failure in name resolution) in /build/php-8.1.12/ext/fileinfo/run-tests.php on line 1172

The test script was unable to automatically send the report to PHP's QA Team
Please send /build/php-8.1.12/ext/fileinfo/php_test_results_20221112_1419.txt to qa-reports@lists.php.net manually, thank you.
make: *** [Makefile:135: test] Error 1
```

### Additional context
~~Assuming #200839 was the issue (even if `fileinfo` wasn't touched). Looks like tests try to access the network or filesystem?~~ Unsure what caused this now. I *am* running ZFS.

### Notify maintainers
@etu ?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.8, NixOS, 22.11 (Raccoon), 22.11.20221112.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(toastal): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200864
