From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] R 4.2.0
Date: Thu, 05 May 2022 01:38:07 +0000
Message-ID: <171597.c1118085493@nixpkgs.nixlore.dev>
In-Reply-To: <171597@nixpkgs.nixlore.dev>
References: <171597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171597#issuecomment-1118085493
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RStudio is currently failing, though it's unrelated to this (RStudio doesn't like the latest glibc with the non-constexpr MINSIGSTKSZ). Doesn't seem to be a fix upstream yet.

@bcdarwin ocaml-r is also failing:
```
write_internal_stub.c: In function 'ocamlr_write_lisplist_carval':
write_internal_stub.c:50:21: error: invalid use of undefined type 'struct SEXPREC'
   50 |   Sexp_val(lisplist)->u.listsxp.carval = Sexp_val(elmnt);
```
I tried bumping to latest release (0.5.0) to see if this had been resolved, but then it fails to find R headers (R.h). Not sure why, it's using `pkg-config`? Don't know much about ocaml...
