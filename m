From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gd: 2.3.0 -> 2.3.3
Date: Tue, 21 Sep 2021 23:17:25 +0000
Message-ID: <138417.c924456709@nixpkgs.nixlore.dev>
In-Reply-To: <138417@nixpkgs.nixlore.dev>
References: <138417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138417#issuecomment-924456709
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails build at least for `php80Extensions.gd`:

```
/build/php-8.0.10/ext/gd/gd.c: In function 'zif_imageflip':
/build/php-8.0.10/ext/gd/gd.c:3529:8: error: 'GD_FLIP_VERTICAL' undeclared (first use in this function)
 3529 |   case GD_FLIP_VERTICAL:
      |        ^~~~~~~~~~~~~~~~
/build/php-8.0.10/ext/gd/gd.c:3533:8: error: 'GD_FLIP_HORIZONTAL' undeclared (first use in this function)
 3533 |   case GD_FLIP_HORIZONTAL:
      |        ^~~~~~~~~~~~~~~~~~
/build/php-8.0.10/ext/gd/gd.c:3537:8: error: 'GD_FLIP_BOTH' undeclared (first use in this function)
 3537 |   case GD_FLIP_BOTH:
      |        ^~~~~~~~~~~~
```

As if header inclusion is missing.
