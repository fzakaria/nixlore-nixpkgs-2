From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.jinx: build .so file
Date: Fri, 07 Apr 2023 13:24:46 +0000
Message-ID: <224238.c1500286842@nixpkgs.nixlore.dev>
In-Reply-To: <224238@nixpkgs.nixlore.dev>
References: <224238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224238#issuecomment-1500286842
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM.
>
> I also test it in Emacs and it works well.

how did you so? because in mine there is no jinx-mod.so
```
ls /nix/store/a540b8fnvz1dvxri6nx9cmjhrbzzm5nw-emacs-jinx-20230406.1603/share/emacs/site-lisp/elpa/jinx-20230406.1603
emacs-module.h	jinx-autoloads.el  jinx.el  jinx.elc  jinx-mod.c  jinx-pkg.el
```
```
ls /nix/store/acvhq5mf297iwap8wiknbw9r2bj2dihg-emacs-packages-deps/share/emacs/site-lisp/elpa/jinx-20230406.1603
emacs-module.h	jinx-autoloads.el  jinx.el  jinx.elc  jinx-mod.c  jinx-pkg.el
```
so when I try to jinx-mode on Emacs
```
cc -I. -O2 -Wall -Wextra -fPIC -shared -o jinx-mod.so jinx-mod.c -I/usr/include/enchant-2 -lenchant-2
jinx-mod.c:19:10: fatal error: 'enchant.h' file not found
#include <enchant.h>
         ^~~~~~~~~~~
1 error generated.
Jinx: Compilation of jinx-mod.so failed
```
