From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdlib-purple: init at 0.8.1, telegram-purple: remove
Date: Sun, 10 Jul 2022 17:44:46 +0000
Message-ID: <180957.c1179770313@nixpkgs.nixlore.dev>
In-Reply-To: <180957@nixpkgs.nixlore.dev>
References: <180957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180957#issuecomment-1179770313
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure if we want to alias telegram-purple?

Currently even sha256 of telegram-purple is broken:
```
source> trying https://github.com/majn/telegram-purple/archive/v1.3.1.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> 100  195k    0  195k    0     0   106k      0 --:--:--  0:00:01 --:--:--  319k
source> unpacking source archive /build/v1.3.1.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/h7zs5wx0ijq6211xz4bhkymmziy1jxnc-source.drv':
         specified: sha256-14VzCMvzAEmye0N98r+P+ub5CeA9vu8c/xqefuWVI10=
            got:    sha256-0OvpC2n9FQfa55Mty7Vm9TzyhVqdq1yAae0vcW4cW+U=
error: 1 dependencies of derivation '/nix/store/0abgv564cwnnra1x0ps50yml05znrwyq-telegram-purple-1.3.1.drv' failed to build
```
So I guess nobody actually use it.
And tdlib-purple is not 1-to-1 replacement for telegram-purple, it's another implementation with some features still missed (e.g. retrieving history on first login), so I don't think we need alias for it.
