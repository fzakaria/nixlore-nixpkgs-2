From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sphinxcontrib-{actdiag,nwdiag,seqdiag}: init at 2.0.0
Date: Tue, 18 May 2021 08:54:24 +0000
Message-ID: <122556.rc634180918@nixpkgs.nixlore.dev>
In-Reply-To: <122556.rc633958123@nixpkgs.nixlore.dev>
References: <122556@nixpkgs.nixlore.dev> <122556.rc633958123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122556#discussion_r634180918
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-seqdiag/default.nix b/pkgs/development/python-modules/sphinxcontrib-seqdiag/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "2.0.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-THJ1ra/W2X/lQaDjGbL27VMn0lWPJApwgKMrPhL0JY0=";
> +  };
> +
> +  buildInputs = [ mock sphinx-testing ];

There are tests for these packages, but I wasn't able to get `unittest` to run them after some experimentation, that appears to have been the conclusion in the existing `sphinxcontrib-blockdiag` package too:

https://github.com/NixOS/nixpkgs/blob/42add18071279a9bfbffcf807976ce72925826e1/pkgs/development/python-modules/sphinxcontrib-blockdiag/default.nix#L23-L24

I've removed these inputs and added a `pythonImportsCheck` for each package.
