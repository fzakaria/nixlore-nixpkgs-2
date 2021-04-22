From: "mjsir911" <mjsir911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package php-with-extensions-7.3.25 be without phpize,and no php-dev package
Date: Thu, 22 Apr 2021 06:43:42 +0000
Message-ID: <110826.c824583863@nixpkgs.nixlore.dev>
In-Reply-To: <110826@nixpkgs.nixlore.dev>
References: <110826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110826#issuecomment-824583863
X-GitHub-Login: mjsir911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I think I have a solution for this, but it requires a bit of a rewrite.

php can load `.ini` files with `PHP_INI_SCAN_DIR`. This means that `php.withExtensions()` could just be a base php environment plus a few directories with the extension's `ini` configuration files.

I see that the existing `phpWithExtensions` uses `PHP_INI_SCAN_DIR`, but I don't think wrapping the `/bin/php` with it is enough since `php-config` returns an unwrapped binary, but having `PHP_INI_SCAN_DIR` set in the environment fixes it.

I don't have much experience with nixpkgs, but I'm going to take a shot at it. Ideally `phpWithExtensions` would just return the existing derivation with just an environment variable set :)
