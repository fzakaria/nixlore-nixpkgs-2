From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uwsgi with php plugin doesn't compile
Date: Tue, 08 Sep 2020 11:41:53 +0000
Message-ID: <97352.c688812624@nixpkgs.nixlore.dev>
In-Reply-To: <97352@nixpkgs.nixlore.dev>
References: <97352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97352#issuecomment-688812624
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the above changes the compile command is (stripped of some of the options and defines):
```
gcc
-fPIC
-shared
-o /nix/store/98l6in3hxjv3zglaajkhacpw0jfqsby0-uwsgi-2.0.19.1/lib/uwsgi/php_plugin.so
…
-I/nix/store/6a7ys7yzpnzwirbch4qycz2lxix2gm96-php-session-7.4.8-dev/include
-I/nix/store/ckklsxzdp10myy6i9a5qdy1cxxvqkbfa-pcre-8.44-dev/include
-I/nix/store/90n4d0cjgiw190zvq501q1p6j4xsn1r9-jansson-2.13.1/include
-I/nix/store/na6yq1y381j78677iph8p8l92igqbg84-php-7.4.8-dev/include/php
-I/nix/store/na6yq1y381j78677iph8p8l92igqbg84-php-7.4.8-dev/include/php/main
-I/nix/store/na6yq1y381j78677iph8p8l92igqbg84-php-7.4.8-dev/include/php/TSRM
-I/nix/store/na6yq1y381j78677iph8p8l92igqbg84-php-7.4.8-dev/include/php/Zend
-I/nix/store/na6yq1y381j78677iph8p8l92igqbg84-php-7.4.8-dev/include/php/ext
-I/nix/store/na6yq1y381j78677iph8p8l92igqbg84-php-7.4.8-dev/include/php/ext/date/lib
…
-lcrypt
-largon2
-lresolv
-lcrypt
-lrt
-lm
-ldl
-lxml2
-lpcre2-8
-lcrypt
-largon2
-lxml2
-lcrypt
-lphp7
```
Obviously there are no `-L` flags to gcc.
