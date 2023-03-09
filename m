From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add wrapper to run command line with grammar sources
Date: Thu, 09 Mar 2023 01:37:39 +0000
Message-ID: <217216.c1461137018@nixpkgs.nixlore.dev>
In-Reply-To: <217216@nixpkgs.nixlore.dev>
References: <217216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217216#issuecomment-1461137018
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why this is happening, but I think it might have something to do with there being 2 languages registered for .md files? (`tree-sitter-markdown` and `tree-sitter-markdown-inline`)

I started working on a fix for these but it needs more testing to make sure it doesn't break other tree-sitter consumers, but you can try this in the meanwhile:

```
nix run github:mrene/nixpkgs/tree-sitter-wrapper-test#tree-sitter.withAllGrammarSources parse file.md
```
