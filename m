From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set PHP_INI_SCAN_DIR only if not set
Date: Mon, 20 Mar 2023 00:41:35 +0000
Message-ID: <221845.rc1141519252@nixpkgs.nixlore.dev>
In-Reply-To: <221845.rc1141032561@nixpkgs.nixlore.dev>
References: <221845@nixpkgs.nixlore.dev> <221845.rc1141032561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221845#discussion_r1141519252
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -170,19 +170,19 @@ let
>                ln -s ${extraInit} $out/lib/php.ini
>  
>                if test -e $out/bin/php; then
> -                wrapProgram $out/bin/php --set PHP_INI_SCAN_DIR $out/lib
> +                wrapProgram $out/bin/php --set-default PHP_INI_SCAN_DIR $out/lib

> That stock php.ini loads whatever extensions are available.

The issue there is no stock `php.ini`:

```ShellSession
$ php --info | grep -E 'Configuration File|\.ini files'
Configuration File (php.ini) Path => /nix/store/9dr0yiky45hnrvgkk2gybijxbssm7b80-php-8.2.3/lib
Loaded Configuration File => (none)
Scan this dir for additional .ini files => /nix/store/b7nhlzic3y18ckngxg3zxjqnicjbqajd-php-with-extensions-8.2.3/lib
Additional .ini files parsed => /nix/store/b7nhlzic3y18ckngxg3zxjqnicjbqajd-php-with-extensions-8.2.3/lib/php.ini
```

Compare with Fedora:

```ShellSession
$ php --info | grep -E 'Configuration File|\.ini files'
Configuration File (php.ini) Path => /etc
Loaded Configuration File => /etc/php.ini
Scan this dir for additional .ini files => /etc/php.d
Additional .ini files parsed => /etc/php.d/10-opcache.ini,
$ PHP_INI_SCAN_DIR= php --info | grep -E 'Configuration File|\.ini files'
Configuration File (php.ini) Path => /etc
Loaded Configuration File => /etc/php.ini
Scan this dir for additional .ini files => (none)
Additional .ini files parsed => (none)
```

And since because

1. Nix does not allow dependency cycles between packages
2. There is no central location where PHP could look for extensions
3. Nixpkgs builds extensions as separate packages

Nixpkgs needs some method of passing the extensions to php. We have decided to use `PHP_INI_SCAN_DIR`.

> Now, the whole point is, that once a custom ini location is specified, all stock configuration from nix is gone and instead (not additionally!) the custom configuration is loaded. That’s exactly the same behavior as if nix would not set the stock nix configuration via `PHP_INI_SCAN_DIR` but instead use the built-in php.ini location.

Second issue, Nixpkgs makes this worse since it goes further in decoupling modules from core PHP package:

```ShellSession
$ PHP_INI_SCAN_DIR= php -m
[PHP Modules]
Core
date
hash
json
libxml
pcre
Phar
random
Reflection
SPL
standard
xml

[Zend Modules]
```

Again, contrast this with Fedora:

```ShellSession
$ PHP_INI_SCAN_DIR= php -m
[PHP Modules]
Core
date
filter
hash
json
libxml
openssl
pcntl
pcre
readline
Reflection
session
SPL
standard
zlib

[Zend Modules]
```

> Point is: dropping all stock configuration is the right thing, as it’s the job of the tool building upon `PHP_INI_SCAN_DIR` to reconfigure PHP in whatever way desired.

And third issue, if you drop the `ini` file from the wrapped package, you will not be able to re-add the extensions since there is no [`extension_dir`](https://www.php.net/manual/en/ini.core.php#ini.extension-dir) config.

So perhaps my point is that Nixpkgs’s wrapper is unsuitable for any use case that touches `PHP_INI_SCAN_DIR` and this PR just trades one breakage for another.

I guess an optimal solution would be patching PHP to accept `NIX_PHP_CONFIG_FILE` and then have the wrapper use that instead of relying on `PHP_INI_SCAN_DIR`. We could make `php.buildEnv` do a `symlinkJoin` of all enabled extensions and pass it through `extension_dir` config option in the wrapper.
