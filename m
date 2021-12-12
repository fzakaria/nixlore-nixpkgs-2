From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emacsPackages.tree-sitter: fix grammar/native executor
Date: Sun, 12 Dec 2021 02:59:25 +0000
Message-ID: <150239.c991825757@nixpkgs.nixlore.dev>
In-Reply-To: <150239@nixpkgs.nixlore.dev>
References: <150239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150239#issuecomment-991825757
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.
```
nix-build -I nixpkgs=. -o emacs -E "let pkgs = (import <nixpkgs> {}); in
  pkgs.emacs.pkgs.withPackages (epkgs: (with epkgs; [
    tree-sitter tree-sitter-langs tsc
  ]))"
./emacs/bin/emacs -q --batch --eval "(progn
  (require 'tree-sitter)
  (require 'tree-sitter-langs)
  (insert \"public class Foo {}\") 
  (java-mode) 
  (tree-sitter-mode) 
  (print (tsc-tree-to-sexp tree-sitter-tree)))"
```
prints:
```
"(program (class_declaration (modifiers) name: (identifier) body: (class_body)))"
```
