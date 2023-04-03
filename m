From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.jinx: build .so file
Date: Mon, 03 Apr 2023 18:37:16 +0000
Message-ID: <224238.c1494796286@nixpkgs.nixlore.dev>
In-Reply-To: <224238@nixpkgs.nixlore.dev>
References: <224238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224238#issuecomment-1494796286
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took all your feedback into account and left one question.

I can't make nixpkgs-review to check my PR as I'm getting unrelated errors:

```
error: attribute 'mysql-client' missing

       at /home/cassou/.cache/nixpkgs-review/pr-224238-3/nixpkgs/pkgs/development/lisp-modules/ql.nix:59:22:

           58|     cl-mysql = super.cl-mysql.overrideLispAttrs (o: {
           59|       nativeLibs = [ pkgs.mysql-client ];
             |                      ^
           60|     });

       … while evaluating the attribute 'nativeLibs' of the derivation 'cl-mysql-20200610-git'

       at /home/cassou/.cache/nixpkgs-review/pr-224238-3/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:302:7:

          301|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          302|       name =
             |       ^
          303|         let

       … while querying the derivation named 'cl-mysql-20200610-git'
https://github.com/NixOS/nixpkgs/pull/224238 failed to build
```
