From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: Fix bazel query and provide a default java toolchain
Date: Fri, 09 Oct 2020 08:36:25 +0000
Message-ID: <98611.c706050278@nixpkgs.nixlore.dev>
In-Reply-To: <98611@nixpkgs.nixlore.dev>
References: <98611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98611#issuecomment-706050278
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with `bazel query` is that it doesn't take configuration into account. Meaning it won't evaluate `select`s or apply platform constraints to select a toolchain. The `cquery` command is an alternative that does take configuration into account. In the `rules_haskell/tutorial` example it seems to work without error (cc @Infinisil)
```
$ nix-shell --pure ../shell.nix --run 'bazel cquery --nohost_deps --noimplicit_deps "deps(//main:demorgan)"'
...
//main:demorgan (e05802078203a74d9644c5b7ab2f441c7edc77c7cf9c943d34e190a170d74972)
//lib:booleans (e05802078203a74d9644c5b7ab2f441c7edc77c7cf9c943d34e190a170d74972)
//main:Main.hs (null)
//main:base (e05802078203a74d9644c5b7ab2f441c7edc77c7cf9c943d34e190a170d74972)
//lib:Bool.hs (null)
...
```
