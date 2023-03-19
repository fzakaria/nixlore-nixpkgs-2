From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set PHP_INI_SCAN_DIR only if not set
Date: Sun, 19 Mar 2023 12:08:27 +0000
Message-ID: <221845.rc1141344896@nixpkgs.nixlore.dev>
In-Reply-To: <221845.rc1141032881@nixpkgs.nixlore.dev>
References: <221845@nixpkgs.nixlore.dev> <221845.rc1141032881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221845#discussion_r1141344896
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix

Looks like PHPStan mentioned in the [previous PR](https://github.com/NixOS/nixpkgs/pull/157287) also [uses XdebugHandler](https://github.com/phpstan/phpstan-src/blob/44e0d9a87798c940a9abeaa2b6fe6d0b04611f16/src/Command/CommandHelper.php#L103-L106) so based on https://gist.github.com/guillemcanal/92f4a97bb31d25522a9a7658a5ff5019, maybe something like:
```php
<?php

require __DIR__ . '/vendor/autoload.php';

// Most PHP CLI tools run this snippet to disable Xdebug at runtime
use Composer\XdebugHandler\XdebugHandler;

assert(extension_loaded('xdebug'), 'Xdebug extension should be available before running XdebugHandler.');

$xdebug = new XdebugHandler('myCliApp');
$xdebug->setPersistent();
$xdebug->check();
unset($xdebug);

assert(!function_exists('xdebug_info') || in_array('off', xdebug_info( 'mode' ), true), 'Xdebug should be disabled after running XdebugHandler.');
assert(extension_loaded('pdo'), 'PDO extension should be still available after running XdebugHandler.');
```
