From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.findlib: Allow built-in libraries to clash
Date: Mon, 30 Jan 2023 19:16:28 +0000
Message-ID: <213577.c1409198583@nixpkgs.nixlore.dev>
In-Reply-To: <213577@nixpkgs.nixlore.dev>
References: <213577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213577#issuecomment-1409198583
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce the issue, inside `nix-shell -A pkgsStatic.ocamlPackages.batteries` I get
```
[nix-shell:~/src/nixpkgs]$ ocamlfind list
bigarray            (version: [distributed with Ocaml])
bytes               (version: [distributed with OCaml 4.02 or above])
camlp-streams       (version: n/a)
compiler-libs       (version: [distributed with Ocaml])
compiler-libs.bytecomp (version: [distributed with Ocaml])
compiler-libs.common (version: [distributed with Ocaml])
compiler-libs.native-toplevel (version: [distributed with Ocaml])
compiler-libs.optcomp (version: [distributed with Ocaml])
compiler-libs.toplevel (version: [distributed with Ocaml])
dynlink             (version: [distributed with Ocaml])
findlib             (version: 1.9.6)
findlib.dynload     (version: 1.9.6)
findlib.internal    (version: 1.9.6)
findlib.top         (version: 1.9.6)
num                 (version: 1.0)
num-top             (version: 1.1)
num.core            (version: 1.0)
oUnit               (version: 2.2.6)
oUnit.advanced      (version: n/a)
oUnit.threads       (version: n/a)
ocamldoc            (version: [distributed with Ocaml])
ounit2              (version: 2.2.6)
ounit2.advanced     (version: 2.2.6)
ounit2.threads      (version: 2.2.6)
qcheck              (version: 0.20)
qcheck-core         (version: 0.20)
qcheck-core.runner  (version: 0.20)
qcheck-ounit        (version: 0.20)
seq                 (version: [distributed with OCaml 4.07 or above])
stdlib              (version: [distributed with Ocaml])
stdlib-shims        (version: 0.3.0)
str                 (version: [distributed with Ocaml])
threads             (version: [distributed with Ocaml])
threads.none        (version: [internal])
threads.posix       (version: [internal])
unix                (version: [distributed with Ocaml])
```
so no clash

------


An alternative to hard coding the list of builtins would be to run ocamlfind list with empty OCAMLPATH.
