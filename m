From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camlboot: init unstable-2021-09-08
Date: Sun, 19 Sep 2021 19:22:25 +0000
Message-ID: <138519.rc711790808@nixpkgs.nixlore.dev>
In-Reply-To: <138519.rc711771959@nixpkgs.nixlore.dev>
References: <138519@nixpkgs.nixlore.dev> <138519.rc711771959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138519#discussion_r711790808
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/camlboot.nix b/pkgs/development/compilers/ocaml/camlboot.nix
> @@ -0,0 +1,52 @@
> [...]
> +    sha256 = "JFj9C1HqHpUgbq6cFvIfd6mOPy67s2C9ZPWMqsrB4d0=";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [ guile ];
> +
> +  postPatch = ''
> +    patchShebangs compile_ocamlc.sh

I was mistaken, in my original suggestion I misread `patchPhase` instead of `postPatch`.

The phases are different from the pre/post hooks - the default phases call their pre/post hooks so you can add custom setup/cleanup logic with pre/post commands. But if you define a custom e.g. `buildPhase`, you have to explicitly say `runHook preBuild` at the start and `runHook postBuild`at the end or they won't get called. There's a nixpkgs-hammering linter check for this which probably explains it better: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
