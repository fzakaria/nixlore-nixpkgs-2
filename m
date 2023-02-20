From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add wrapper to run command line with grammar sources
Date: Mon, 20 Feb 2023 20:36:26 +0000
Message-ID: <217216.rc1112303152@nixpkgs.nixlore.dev>
In-Reply-To: <217216.patch.32abfde77f08@nixpkgs.nixlore.dev>
References: <217216@nixpkgs.nixlore.dev> <217216.patch.32abfde77f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217216#discussion_r1112303152
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -105,6 +108,26 @@ let
> [...]
> +          "${grammars}"
> +        ]
> +      }
> +    '';
> +    destination = "/config.json";
> +  };
> +
> +  withGrammarSources = writeShellApplication {

```suggestion
  # The tree-sitter command-line tool allows running queries on source code, and 
  # generating ctags-compatible files. In order to do that it needs grammar sources. 
  # By default, the derivation doesn't have the required links to allow the binary to    
  # find its configuration.

  # With this wrapper one can directly run the command line tool as such:
  # $ nix run nixpkgs#tree-sitter.withGrammarSources -- tags /path/to/file
  withGrammarSources = writeShellApplication {
```
