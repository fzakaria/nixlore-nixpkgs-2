From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `php81.extensions.oci8` does not work on a specific computer
Date: Mon, 12 Sep 2022 09:46:43 +0000
Message-ID: <190905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190905
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

### Describe the bug

Opening an issue because I'm out of ideas and this is the first time I see such issue with Nix.

Context: I provide a `flake.nix` for my colleagues so they can work on PHP and the `oci8` driver (Oracle PHP extension), you can find the very basic flake file here: https://gist.github.com/drupol/aa54c05ed75b6b742c778371b5d742c7

The host computer is an Ubuntu 22.04 running on a HP zbook (Intel(R) Xeon(R) E-2286M  CPU @ 2.40GHz) with Nix 2.11.0.

![image](https://user-images.githubusercontent.com/252042/189623491-34d42534-c365-45b3-9bd8-d32338019b42.png)

When running the flake, the compilation of the oci8 driver is fine just like any other computers where it is used to run... but when running the php interpreter, php is unable to load the driver:

```
$ php -v
Warning: PHP Startup: Unable to load dynamic library '/nix/store/5jhrmmpig5xbg4qs55bj6r5n4ggv9mna-php-oci8-3.0.1/lib/php/extensions/oci8.so' (tried: /nix/store/5jhrmmpig5xbg4qs55bj6r5n4ggv9mna-php-oci8-3.0.1/lib/php/extensions/oci8.so (libaio.so.1: cannot open shared object file: No such file or directory), /nix/store/h1w3r49x3dh7v65aqkdbdixbw1ybcrkv-php-8.1.9/lib/php/extensions//nix/store/5jhrmmpig5xbg4qs55bj6r5n4ggv9mna-php-oci8-3.0.1/lib/php/extensions/oci8.so.so (/nix/store/h1w3r49x3dh7v65aqkdbdixbw1ybcrkv-php-8.1.9/lib/php/extensions//nix/store/5jhrmmpig5xbg4qs55bj6r5n4ggv9mna-php-oci8-3.0.1/lib/php/extensions/oci8.so.so: cannot open shared object file: No such file or directory)) in Unknown on line 0
PHP 8.1.9 (cli) (built: Aug  2 2022 13:02:24) (ZTS)
Copyright (c) The PHP Group
Zend Engine v4.1.9, Copyright (c) Zend Technologies
    with Zend OPcache v8.1.9, Copyright (c), by Zend Technologies
```

We tried to do `ldd` on the `/nix/store/5jhrmmpig5xbg4qs55bj6r5n4ggv9mna-php-oci8-3.0.1/lib/php/extensions/oci8.so` and it's not returning anything. However, it does work well on other Ubuntu machines with the same hardware.

What can we do to unblock the situation? Do you have any clue?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190905
