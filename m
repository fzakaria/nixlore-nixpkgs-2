From: "b3nj5m1n" <b3nj5m1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add wrapper to run command line with grammar sources
Date: Wed, 08 Mar 2023 23:44:23 +0000
Message-ID: <217216.c1461042336@nixpkgs.nixlore.dev>
In-Reply-To: <217216@nixpkgs.nixlore.dev>
References: <217216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217216#issuecomment-1461042336
X-GitHub-Login: b3nj5m1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, first of all, this is really cool, I've been trying to get the tree-sitter CLI working properly for months.

This seems to work well for most languages, (I successfully tested it with rust, python, nix and toml) but it seems to have trouble with Markdown. Here's what happens when I try to `tree-sitter parse` a markdown file:
```
Failed to load language for file name markdownfile.md

Caused by:
    0: Failed to read grammar.json
    1: No such file or directory (os error 2)
```

I'm not sure why this is happening, but I think it might have something to do with there being 2 languages registered for .md files? (`tree-sitter-markdown` and `tree-sitter-markdown-inline`)
