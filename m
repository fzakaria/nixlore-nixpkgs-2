From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add wrapper to run command line with grammar sources
Date: Tue, 21 Feb 2023 04:15:01 +0000
Message-ID: <217216.c1437836897@nixpkgs.nixlore.dev>
In-Reply-To: <217216@nixpkgs.nixlore.dev>
References: <217216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217216#issuecomment-1437836897
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I refactored the existing code a bit (and confirmed the outputs were the same) in order to expose a mechanism to select which sources would be included with the wrapper, since getting all grammar sources can end up pulling up a lot of dependencies (my laptop started compiling ghc while I was testing).

You can now pick a language with `tree-sitter.withGrammarSources(p: [p.tree-sitter-rust])` and still use it via `nix run` with `tree-sitter.withAllGrammarSources`.

The sources themselves are now exported as a passthru attribute `grammarSources` along with the built grammars, it should be easier to reference them directly.

I included gcc as a runtime dependency considering the tool itself forks into the compiler to dynamically compile and load any parser source, and passes down some preprocessor directives.

Docs were added on top of the relevant attributes, and in the package's long description.
