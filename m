From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: 0.4.4 -> 0.5.0
Date: Tue, 29 Jun 2021 09:17:20 +0000
Message-ID: <110837.c870426904@nixpkgs.nixlore.dev>
In-Reply-To: <110837@nixpkgs.nixlore.dev>
References: <110837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110837#issuecomment-870426904
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated locally to latest nightly, but build fails with
```
  /nix/store/aigvlxh2aqjqd1wcnk1dr8cjml6dq846-binutils-2.35.1/bin/ld: /build/nvim.Naorac.ltrans27.ltrans.o: in function `node_rawquery':
  <artificial>:(.text+0x11d8): undefined reference to `ts_query_cursor_set_match_limit'
  collect2: error: ld returned 1 exit status
  make[2]: *** [src/nvim/CMakeFiles/nvim.dir/build.make:3525: bin/nvim] Error 1
  make[1]: *** [CMakeFiles/Makefile2:3027: src/nvim/CMakeFiles/nvim.dir/all] Error 2
  make: *** [Makefile:171: all] Error 2
```
Caused by https://github.com/neovim/neovim/pull/14915 (see discussion below)

The issue is that current neovim build depends on unreleased tree-sitter functionality.
Should we patch tree-sitter? It doesn't sound like the patchset would be small according to https://github.com/neovim/neovim/pull/14915#issuecomment-870423051

Otherwise, perhaps we can reach out to tree-sitter maintainters and ask if they would make a new release before Friday?
