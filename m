From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: validate and add script dependencies
Date: Mon, 25 Dec 2023 21:14:49 +0000
Message-ID: <254409.r1795953313@nixpkgs.nixlore.dev>
In-Reply-To: <254409@nixpkgs.nixlore.dev>
References: <254409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254409#pullrequestreview-1795953313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you take a look at the darwin failure?

```
[resholve context] RESHOLVE_INPUTS=/nix/store/dsvdw81x1nzb0c2lr5shywmwffl8dw1s-coreutils-9.4/bin:/nix/store/g2qniscln5apisz3x1kc9cm3pfpsvk58-file-5.45/bin:/nix/store/i55qnx9sxzbgh9r10w8pwj7p5sxbxhzn-gnugrep-3.11/bin:/nix/store/hjkvi2f3vnvm2b7yvnk5vya0fwn0cfb1-gnused-4.9/bin:/nix/store/v3ghbbzjg8vxl3asgj5j5dxjmpbafbw8-gnutar-1.35/bin:/nix/store/jsd6ghbb4x1clbiz2nzbxlxf1whjnx5v-libiconv-50/bin:/nix/store/0kfwzwrp3hw8hdn9zijvrpc91rqsh5ic-procps-1003.1-2008/bin:/nix/store/ng2flfad5y4smcadfkmsiws9izb1f7gj-ncurses-6.4/bin
[resholve context] RESHOLVE_INTERPRETER=/nix/store/d2khhk4xpwpk9khvhp8n6r3k9si03ax1-bash-5.2-p21/bin/bash
[resholve context] RESHOLVE_KEEP='$prog $c1 $c2 $c3 $c4 $c5 $cmd $colorizer $HOME'
[resholve context] /nix/store/yld6gqlkilq709i9njdzl054f4dvh09a-resholve-0.9.1/bin/resholve --overwrite bin/lesspipe.sh
  locale=$(locale|grep LC_CTYPE|tr -d '"') || locale=utf-8
           ^~~~~~
'/nix/store/jyzdmbrkm2k5n8a4njcf8q2s8j3vz1fi-lesspipe-2.11/bin/lesspipe.sh':799: Couldn't resolve command 'locale'
/nix/store/ch57cwfzm3q792wsllq4f05zr9nrfc69-stdenv-darwin/setup: line 140: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/1kyisswj1ghi7xk03iybsvv7gkjin547-lesspipe-2.11.drv' failed with exit code 3;
```
