From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] antlr4: 4.8.x -> 4.11.x
Date: Wed, 28 Dec 2022 08:18:12 +0000
Message-ID: <207851.rc1058145029@nixpkgs.nixlore.dev>
In-Reply-To: <207851.rc1057920889@nixpkgs.nixlore.dev>
References: <207851@nixpkgs.nixlore.dev> <207851.rc1057920889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207851#discussion_r1058145029
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/explorerscript/default.nix b/pkgs/development/python-modules/explorerscript/default.nix
> @@ -26,8 +27,33 @@ buildPythonPackage rec {
> [...]
> +  disabledTestPaths = [
> +    # test fixtures are incompatible with more recent antlr4 versions
> +    "tests/compiler/macros_imports_test.py"
> +  ];
> +
> +  pythonImportsCheck = [
> +    "explorerscript"
> +  ];

Running `antlr -Dlanguage=Python3 explorerscript/antlr/{ExplorerScript,SsbScript}.g4` with a newer version of antlr as a patch step should work.
