From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add wrapper to run command line with grammar sources
Date: Fri, 24 Feb 2023 20:29:38 +0000
Message-ID: <217216.rc1117606626@nixpkgs.nixlore.dev>
In-Reply-To: <217216.patch.32abfde77f08@nixpkgs.nixlore.dev>
References: <217216@nixpkgs.nixlore.dev> <217216.patch.32abfde77f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217216#discussion_r1117606626
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -166,6 +211,10 @@ rustPlatform.buildRustPackage {
>        * Fast enough to parse on every keystroke in a text editor
>        * Robust enough to provide useful results even in the presence of syntax errors
>        * Dependency-free so that the runtime library (which is written in pure C) can be embedded in any application
> +
> +      In order to use the command-line tool, import pkgs.tree-sitter.withAllGrammarSources, or pick individual languages with

IMO "import" is not the best choice of word, because it is a nix keyword and you can't `import` this package. Maybe "install" instead, or even "use".
