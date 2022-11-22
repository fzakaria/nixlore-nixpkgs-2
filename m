From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Tue, 22 Nov 2022 15:43:40 +0000
Message-ID: <195606.c1323876690@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1323876690
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick followup on ameba: This is in fact broken on current master, which explains why I couldn't build it as-is here, even against crystal 1.2.

```console
$ nix shell --impure github:nixos/nixpkgs#ameba
error: builder for '/nix/store/x54wnih7sr2ljmymy915li6qw1ba2jc7-ameba-1.0.1.drv' failed with exit code 2;
       last 10 log lines:
       > Error target ameba failed to compile:
       > Showing last frame. Use --error-trace for full trace.
       >
       > In src/ameba/inline_comments.cr:98:65
       >
       >  98 | Tokenizer.new(lexer).run { |t| commented = true if t.type.comment? }
       >                                                                 ^-------
       > Error: undefined method 'comment?' for Symbol
```

It's not clear to me how 1.0.1 could have ever worked with nixpkgs' current versions of crystal. [Ameba 1.0 says crystal 1.4 is the minimum](https://github.com/crystal-ameba/ameba/releases/tag/v1.0.0).

Rolling it forward to support crystal 1.6 (as already done) looks like the right answer.
