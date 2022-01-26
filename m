From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: don't wait configurePhase to set OCAMLFIND_DESTDIR
Date: Wed, 26 Jan 2022 09:11:38 +0000
Message-ID: <152276.c1022003865@nixpkgs.nixlore.dev>
In-Reply-To: <152276@nixpkgs.nixlore.dev>
References: <152276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152276#issuecomment-1022003865
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says this change broke `ocamlPackages.ocaml_libvirt` in `staging`:

```
$ nix build -f. ocamlPackages.ocaml_libvirt -L
...
ocaml-libvirt> ocamlfind install  -ldconf ignore libvirt \
ocaml-libvirt>   ../META *.so *.a *.cma *.cmx *.cmxa *.cmi *.mli
ocaml-libvirt> ocamlfind: Bad configuration: Cannot mkdir /nix/store/iw3q68k4il2zqch2z17ifxygqcs5sjgd-ocaml-libvirt-0.6.1.5/lib/ocaml/4.12.0/site-lib/libvirt because a path component does not exist or is not a directory
ocaml-libvirt> make[1]: *** [Makefile:134: install-opt] Error 2
ocaml-libvirt> make[1]: Leaving directory '/build/source/libvirt'
ocaml-libvirt> make: *** [Makefile:31: install-opt] Error 1
```
