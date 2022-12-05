From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patsh: 0.1.3 -> 0.2.0
Date: Mon, 05 Dec 2022 19:25:41 +0000
Message-ID: <204377.rc1039993791@nixpkgs.nixlore.dev>
In-Reply-To: <204377.rc1038893846@nixpkgs.nixlore.dev>
References: <204377@nixpkgs.nixlore.dev> <204377.rc1038893846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204377#discussion_r1039993791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patsh/default.nix b/pkgs/development/tools/misc/patsh/default.nix
> @@ -1,30 +1,41 @@
> [...]
> +  checkInputs = [ custom ];
>  
> -  TREE_SITTER_BASH = runCommand "tree-sitter-bash" { } ''
> -    mkdir $out
> -    ln -s ${tree-sitter.builtGrammars.tree-sitter-bash}/parser $out/libtree-sitter-bash.a
> +  postPatch = ''
> +    for file in tests/fixtures/*-expected.sh; do
> +      substituteInPlace $file \

It probably wouldn't hurt
