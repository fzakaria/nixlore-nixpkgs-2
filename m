From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: use CXX to compile C++, optimize and strip
Date: Mon, 01 Nov 2021 07:18:15 +0000
Message-ID: <143703.c955992729@nixpkgs.nixlore.dev>
In-Reply-To: <143703@nixpkgs.nixlore.dev>
References: <143703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143703#issuecomment-955992729
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break the build on darwin in the `strip` call: the "-s" flag is for binutils. There's a variable that's meant to cover this (`stripAllFlags`), but in a quick test this was insufficient and it produced the following error:

```
strip: error: symbols referenced by indirect symbol table entries that can't be stripped in: /nix/store/6qgdbfd2wnba6ryr155mfvnqzyvv28y3-tree-sitter-tsx-grammar-0.20.0/parser
___maskrune
__DefaultRuneLocale
dyld_stub_binder
```

Using `strip -x` makes the build succeed, and it looks like they're ok in `:checkhealth` in neovim.
