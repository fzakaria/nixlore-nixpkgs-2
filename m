From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages:_fixes_for_OCaml_=E2=89=A5_5.0?=
Date: Wed, 14 Jun 2023 18:22:42 +0000
Message-ID: <237304.c1591775519@nixpkgs.nixlore.dev>
In-Reply-To: <237304@nixpkgs.nixlore.dev>
References: <237304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237304#issuecomment-1591775519
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bz2 could have been fixed with

```
    postPatch = ''
      substituteInPlace bz2.ml --replace "Pervasives" "Stdlib"
      substituteInPlace bz2.mli --replace "Pervasives" "Stdlib"
    '';
```
