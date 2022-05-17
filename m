From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.23.0
Date: Tue, 17 May 2022 11:00:37 +0000
Message-ID: <157129.c1128727614@nixpkgs.nixlore.dev>
In-Reply-To: <157129@nixpkgs.nixlore.dev>
References: <157129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157129#issuecomment-1128727614
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://hydra.nixos.org/build/176125851/nixlog/3
```console
tinygo.org/x/go-llvm
# tinygo.org/x/go-llvm
ld: library not found for -lcurses
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
crypto/sha512
github.com/google/shlex
go/token
go/scanner
go/ast
golang.org/x/tools/go/ast/astutil
github.com/tinygo-org/tinygo/cgo
# github.com/tinygo-org/tinygo/cgo
ld: library not found for -lffi
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
go/internal/typeparams
go/parser
```

We're already including libffi so that should be alright, we need to do something about ``-lcurses`` though for x86_64-darwin.
