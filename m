From: "lstrojny" <lstrojny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Set PHP_INI_SCAN_DIR only if not set
Date: Sat, 18 Mar 2023 12:36:26 +0000
Message-ID: <221845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221845
X-GitHub-Login: lstrojny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses the preferred binary wrapper and only sets PHP_INI_SCAN_DIR if it isn’t set yet. This is so that users can provide there own PHP_INI_SCAN_DIR, e.g. to restart the current PHP process without xdebug.
E.g. composer/xdebug-handler uses this mechanism to turn off xdebug (https://github.com/composer/xdebug-handler/blob/cf19e3380ffd84cea4a2cbfcc599ea07ef01f18a/src/XdebugHandler.php#L441)

###### Things done

- Built on platform(s)
  - [x] aarch64-darwin
  - [x] Verified that https://github.com/composer/xdebug-handler works afterwards

#### Reproduction

Given this script with `composer/xdebug-handler` installed:
```php
<?php
include 'vendor/autoload.php';

var_dump('XDEBUG LOADED', extension_loaded('xdebug'));

$handler = new \Composer\XdebugHandler\XdebugHandler('repro');
$handler->setPersistent();
$handler->check();
```
#### Before the change
```
string(13) "XDEBUG LOADED"
bool(true)
Cannot load Zend OPcache - it was already loaded

Warning: Module "mbstring" is already loaded in Unknown on line 0

Warning: Module "filter" is already loaded in Unknown on line 0

Warning: Module "intl" is already loaded in Unknown on line 0

Warning: Module "openssl" is already loaded in Unknown on line 0

Warning: Module "dom" is already loaded in Unknown on line 0

Warning: Module "tokenizer" is already loaded in Unknown on line 0

Warning: Module "xmlwriter" is already loaded in Unknown on line 0

Warning: Module "SimpleXML" is already loaded in Unknown on line 0

Warning: Module "curl" is already loaded in Unknown on line 0

Warning: Module "zlib" is already loaded in Unknown on line 0

Warning: Module "ctype" is already loaded in Unknown on line 0
string(13) "XDEBUG LOADED"
bool(true)
```
#### After the change
```
string(13) "XDEBUG LOADED"
bool(true)
string(13) "XDEBUG LOADED"
bool(false)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221845
base-commit: 96f6f7c7fc7da4d3effb7f059a441634f42bea12
