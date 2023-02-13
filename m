From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: add `buildGrammar` to `passthru`
Date: Mon, 13 Feb 2023 10:11:07 +0000
Message-ID: <209198.c1427670101@nixpkgs.nixlore.dev>
In-Reply-To: <209198@nixpkgs.nixlore.dev>
References: <209198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209198#issuecomment-1427670101
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks, sorry to spoil this PR! I have a few grammar overrides using `extraGrammars` that have stopped working after these changes, and I can't figure out why. I would appreciate any help. 

```nix
{
  ts = prev.tree-sitter.override {
    extraGrammars = {
      tree-sitter-scala = final.tree-sitter-scala-master;
      tree-sitter-tsx = final.tree-sitter-tsx-master;
      tree-sitter-typescript = final.tree-sitter-tsx-master;
    };
  };

  treesitterGrammars = ts.withPlugins (p: [
    p.tree-sitter-scala
    p.tree-sitter-nix
    p.tree-sitter-elm
    p.tree-sitter-haskell
    p.tree-sitter-rust
    p.tree-sitter-markdown
    p.tree-sitter-tsx
    p.tree-sitter-typescript
    p.tree-sitter-smithy
  ]);
}
```

Where the grammar overrides are built in the following overlay.

```nix
{
  tsOverlay = f: p: {
    tree-sitter-scala-master = p.tree-sitter.buildGrammar {
      language = "scala";
      version = inputs.tree-sitter-scala.rev;
      src = inputs.tree-sitter-scala;
    };

    tree-sitter-tsx-master = p.tree-sitter.buildGrammar {
      language = "tsx";
      version = inputs.tree-sitter-typescript.rev;
      src = inputs.tree-sitter-typescript;
    };
  };
}
```

Attempting to build my [Neovim configuration](https://github.com/gvolpe/neovim-flake) results in the following error:

```console
$ nix build .#scala
error: attempt to call something which is not a function but a set

       at /nix/store/hsws025hvigmlqr1r4mfzwkhxnnry8wf-source/pkgs/development/tools/parsing/tree-sitter/default.nix:63:17:

           62|           inherit version;
           63|           src = grammar.src or fetchGrammar grammar;
             |                 ^
           64|           location = grammar.location or null;
(use '--show-trace' to show detailed location information)
```

Any ideas what I'm doing wrong with the new changes?
