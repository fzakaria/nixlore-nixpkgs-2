From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Fri, 21 Jan 2022 13:53:59 +0000
Message-ID: <155851.c1018524230@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1018524230
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the case where the manually defined packages could use the quicklisp-imported ones as dependencies

Added that in https://github.com/Uthar/nix-cl/commit/a0eb90a9be566cda33c05d1891c063b4370e4335

It was pretty productive because I could remove most of my package code and just reuse the QL generated things. So thanks a lot for this suggestion @7c6f434c! 

For example, to pin the version of `dexador` which has these dependencies (`lispLibs`):
```
alexandria babel bordeaux-threads chipz chunga cl+ssl
cl-base64 cl-cookie cl-ppcre fast-http fast-io quri
trivial-features trivial-gray-streams trivial-mimes uiop usocket
```
this code in `packages.nix` works:
```
dexador = build-asdf-system {
  inherit (ql.dexador) pname lispLibs;
  version = "20220115";
  src = builtins.fetchTarball {
    url = "https://github.com/fukamachi/dexador/archive/03aaadf18b3cdcfa625627587951fa956bdf490f.tar.gz";
    sha256 = "0hwmzw9l2iqg4v0x59h4amr8bxmxdpc9nd8a3k6xji8g7v25idxw";
  };
};
```
Later on, it will simply pick up updates to its dependencies from the quicklisp generated file. At the same time, anything that depends on `dexador`, either QL-imported or declared manually, will now use *this* version of it.

Though now it's redundant with the `extras` mechanism in `ql.nix`. Meaning *some* customizations can be done in either `ql.nix` or `packages.nix`. Hmmm not sure what to do about that. Myself I would keep non-QL packages in `packages.nix`, and trivial fixes to QL packages (addded native library etc.) in `ql.nix`.
