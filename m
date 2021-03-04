From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "php: Add php package versions to extensions/packages pnames"
Date: Thu, 04 Mar 2021 15:19:15 +0000
Message-ID: <115089.c790694143@nixpkgs.nixlore.dev>
In-Reply-To: <115089@nixpkgs.nixlore.dev>
References: <115089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115089#issuecomment-790694143
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the error I get from PHP at startup:

```
PHP Warning:  PHP Startup: Unable to load dynamic library '/nix/store/rfb869xdp3dal6a5q8mwrpik8svmc60w-php-7.4.15-apcu-5.1.19/lib/php/extensions/php.so' (tried: /nix/store/rfb869xdp3dal6a5q8mwrpik8svmc60w-php-7.4.15-apcu-5.1.19/lib/php/extensions/php.so (/nix/store/rfb869xdp3dal6a5q8mwrpik8svmc60w-php-7.4.15-apcu-5.1.19/lib/php/extensions/php.so: cannot open shared object file: No such file or directory), /nix/store/18rr3d4vm65yaxcfisxx8kxjviqyyq8h-php-7.4.15/lib/php/extensions//nix/store/rfb869xdp3dal6a5q8mwrpik8svmc60w-php-7.4.15-apcu-5.1.19/lib/php/extensions/php.so.so (/nix/store/18rr3d4vm65yaxcfisxx8kxjviqyyq8h-php-7.4.15/lib/php/extensions//nix/store/rfb869xdp3dal6a5q8mwrpik8svmc60w-php-7.4.15-apcu-5.1.19/lib/php/extensions/php.so.so: cannot open shared object file: No such file or directory)) in Unknown on line 0
```

The issue is because https://github.com/NixOS/nixpkgs/blob/1b1bdeac67f6b63a1a5527c4be3081ae7097f693/pkgs/development/interpreters/php/generic.nix#L64 has not been updated to strip the PHP version.
