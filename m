From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php interpreter: bumps
Date: Sun, 08 Jan 2023 18:40:33 +0000
Message-ID: <208928.c1374900193@nixpkgs.nixlore.dev>
In-Reply-To: <208928@nixpkgs.nixlore.dev>
References: <208928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208928#issuecomment-1374900193
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test fails because it tries to read a file using a relative path assuming we are running the tests from the root of the PHP source folder. This is not our case, we are launching the tests from `ext/<extension_name>`.
```
=====================================================================
FAILED TEST SUMMARY
---------------------------------------------------------------------
GH-9968: Preload crash on non-linked class [tests/gh9968.phpt]
=====================================================================


================================================================================
/build/php-8.2.1/ext/opcache/tests/gh9968.phpt
================================================================================
Warning: PHP Startup: Failed to open stream: No such file or directory in /build/php-8.2.1/ext/opcache/tests/gh9968-1.inc on line 3

Warning: PHP Startup: Failed opening 'ext/opcache/tests/gh9968-2.inc' for inclusion (include_path='.:/nix/store/bca038mr2v54v4y36lnq94qrji20bsp8-php-8.2.1/lib/php') in /build/php-8.2.1/ext/opcache/tests/gh9968-1.inc on line 3

Fatal error: Uncaught Error: Class "Root1_Constant_Referencer" not found in /build/php-8.2.1/ext/opcache/tests/gh9968.php:3
Stack trace:
#0 {main}
  thrown in /build/php-8.2.1/ext/opcache/tests/gh9968.php on line 3
================================================================================
```
> I haven't checked super closely but I'm quite certain that this test case did exist in 8.1.13 and 8.2.0 since it was merged back in November which was before the 8.2.0 release. So something may have broken this test case...?

I only checked for PHP 8.2 but the test was not present in the 8.2.0 release.
