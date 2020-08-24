From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: copy directly from $PWD to pick up any applied patches
Date: Mon, 24 Aug 2020 12:39:26 +0000
Message-ID: <95879.c679101758@nixpkgs.nixlore.dev>
In-Reply-To: <95879@nixpkgs.nixlore.dev>
References: <95879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95879#issuecomment-679101758
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure this is correct? I just compiled before and after merging this, and get this diff, where `result-2` is pre-diff and `result` is post-diff
```diff
$ diff -r result-2 result
diff -r result-2/bin/arc result/bin/arc
3c3
< exec /nix/store/5i9100265z0rdfvny48xz72kxnl141pc-php-with-extensions-7.4.8/bin/php /nix/store/bzvx97n5rjkvnj21gyiff1b4zx8knay1-arcanist-20200711/libexec/arcanist/bin/arc "$@"
---
> exec /nix/store/5i9100265z0rdfvny48xz72kxnl141pc-php-with-extensions-7.4.8/bin/php /nix/store/jj7qnd9dgwkin3kzhbqb29vxzqvl5f25-arcanist-20200711/libexec/arcanist/bin/arc "$@"
diff -r result-2/bin/phage result/bin/phage
3c3
< exec /nix/store/5i9100265z0rdfvny48xz72kxnl141pc-php-with-extensions-7.4.8/bin/php /nix/store/bzvx97n5rjkvnj21gyiff1b4zx8knay1-arcanist-20200711/libexec/arcanist/bin/phage "$@"
---
> exec /nix/store/5i9100265z0rdfvny48xz72kxnl141pc-php-with-extensions-7.4.8/bin/php /nix/store/jj7qnd9dgwkin3kzhbqb29vxzqvl5f25-arcanist-20200711/libexec/arcanist/bin/phage "$@"
Only in result/libexec/arcanist/src/parser/xhpast/bin: xhpast
Only in result/libexec/arcanist/support/xhpast: libxhpast.a
Only in result/libexec/arcanist/support/xhpast: node_names.hpp
Only in result/libexec/arcanist/support/xhpast: parser.yacc.o
Only in result/libexec/arcanist/support/xhpast: scanner.lex.o
Only in result/libexec/arcanist/support/xhpast: xhpast
```
This looks to me as though it were a regression, putting `.o` files in the nix store? as `xhpast` is, to the best of my understanding, a support tool for phab, that people don't have to manually call? But then, maybe I'm missing something :)
