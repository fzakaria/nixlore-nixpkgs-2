From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tree-sitter: init at 0.20.0
Date: Thu, 28 Jul 2022 05:01:00 +0000
Message-ID: <183083.c1197664630@nixpkgs.nixlore.dev>
In-Reply-To: <183083@nixpkgs.nixlore.dev>
References: <183083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183083#issuecomment-1197664630
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has a copy of the tree-sitter library as submodule, and builds its own version, which is not too Nix-like, since it should use `tree-sitter` as input: https://github.com/tree-sitter/py-tree-sitter/tree/v0.20.0/tree_sitter.

Also, it needs a compiler to build grammars, I am not sure how that should be declared as propagated inputs.

And there are no tests in the PyPI tarball, you should clone from GitHub, and run them with `unittest`, not with `setup.py`. But it also needs the Python and Javascript grammar repos cloned in order to run the tests.
