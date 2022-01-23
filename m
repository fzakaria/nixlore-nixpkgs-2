From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Sun, 23 Jan 2022 13:23:28 +0000
Message-ID: <155851.c1019484806@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1019484806
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status of `lispPackages` for SBCL and CCL:
```
SBCL: 379/384
 CCL: 375/384
```

Things that don't build are the slashy systems:
```
cl-postgres_slash_tests
cxml_slash_test
s-sql_slash_tests
simple-date_slash_postgres-glue
xpath_slash_test
```

And, additionally for CCL, three packages that are explicitly SBCL-only
```
nyxt
stumpwm
woo
```
Plus `varjo`, which has a CCL-specific bug upstream: https://github.com/cbaggers/varjo/pull/243 - fixed but not yet in Quicklisp.

I would propose another solution to the slashy systems problem. On branch `overridable-drv`, I stole `overridePythonAttrs` from `python-packages.nix` and made it into `overrideLispAttrs`. So slashy-systems could now be built in an ad-hoc way.

Here's a `cl-postgres`+`cl-postgres/tests`:
```
sbclPackages.cl-postgres.overrideLispAttrs (old: {
  systems = old.systems ++ [ "cl-postgres/tests" ];
  lispLibs = old.lispLibs ++ [ sbclPackages.fiveam ];
})
```
This could even be used when a certain package depends on some slashy systems, to provide the dependency in an "anonymous" way - without cluttering the original `sbclPackages.cl-postgres`.

Given their "optionality" nature this seems pretty reasonable to me - what do you think?
