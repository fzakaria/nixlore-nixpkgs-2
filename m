From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygraphviz: 1.6 -> 1.7
Date: Sat, 13 Feb 2021 21:04:32 +0000
Message-ID: <113040.rc575713756@nixpkgs.nixlore.dev>
In-Reply-To: <113040.patch.9ce6f961f4b9@nixpkgs.nixlore.dev>
References: <113040@nixpkgs.nixlore.dev> <113040.patch.9ce6f961f4b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113040#discussion_r575713756
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygraphviz/default.nix b/pkgs/development/python-modules/pygraphviz/default.nix
> @@ -1,40 +1,54 @@
> [...]
> -    # pygraphviz depends on graphviz being in PATH. This patch always prepends
> -    # graphviz to PATH.
> +    # pygraphviz depends on graphviz executables and wc being in PATH
>      (substituteAll {
> -      src = ./graphviz-path.patch;
> -      inherit graphviz;
> +      src = ./path.patch;
> +      path = lib.makeBinPath [ graphviz coreutils ];

Note that wc actually doesn't seem to be used: https://github.com/pygraphviz/pygraphviz/issues/332
