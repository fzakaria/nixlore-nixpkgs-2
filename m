From: "kkharji" <kkharji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlang: use shipped Makefile instead of custom buildPhase
Date: Tue, 22 Feb 2022 08:19:58 +0000
Message-ID: <128527.c1047534570@nixpkgs.nixlore.dev>
In-Reply-To: <128527@nixpkgs.nixlore.dev>
References: <128527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128527#issuecomment-1047534570
X-GitHub-Login: kkharji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sadly building with make from recent version break, 

```bash
The executable './thirdparty/tcc/tcc.exe' does not work.
clang  -std=gnu99 -w -I ./thirdparty/stdatomic/nix -o v1.exe /nix/store/ib3x6kngcgpad7z15wx6dx9zap58gyi9-source/v.c -lm -lpthread
./v1.exe -no-parallel -o v2.exe  cmd/v
vlib/v/parser/parse_type.v:30:25: error: unexpected token `:=`, expecting `{`
   28 |                 ast.Ident {
   29 |                     mut show_non_const_error := false
   30 |                     if mut const_field := p.table.global_scope.find_const('${p.mod}.$size_expr.name') {
      |                                        ~~
   31 |                         if mut const_field.expr is ast.IntegerLiteral {
   32 |                             fixed_size = const_field.expr.val.int()
make: *** [GNUmakefile:94: all] Error 1

```

Unsure why this event looking at exec when I'm on macOS

edit: It seems that I forgot to refer to the `vc` new src. Thanks @nagy
