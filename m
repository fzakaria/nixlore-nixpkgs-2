From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] antlr4: 4.8.x -> 4.11.x
Date: Tue, 27 Dec 2022 21:20:55 +0000
Message-ID: <207851.rc1057920889@nixpkgs.nixlore.dev>
In-Reply-To: <207851.patch.4a0fefa62c63@nixpkgs.nixlore.dev>
References: <207851@nixpkgs.nixlore.dev> <207851.patch.4a0fefa62c63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207851#discussion_r1057920889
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

Please mark the package as broken instead or regenerate contents of `explorerscript/antlr` directory with a newer version of ANTLR as a build step (there are automatically generated files that are only compatible with ANTLR 4.8).
