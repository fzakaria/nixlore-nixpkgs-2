From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: don't wait configurePhase to set OCAMLFIND_DESTDIR
Date: Wed, 26 Jan 2022 09:17:14 +0000
Message-ID: <152276.c1022008531@nixpkgs.nixlore.dev>
In-Reply-To: <152276@nixpkgs.nixlore.dev>
References: <152276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152276#issuecomment-1022008531
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably because `ocamlPackages.ocaml_libvirt` overrides pre/post hooks with phase overrides:

```nix
  buildPhase = "make all opt CPPFLAGS=-Wno-error";
  installPhase = "make install-opt";
```
