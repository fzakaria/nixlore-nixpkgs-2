From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: init at version 0.2.0-840e020
Date: Sat, 23 May 2020 18:35:24 +0000
Message-ID: <88645.rc429568363@nixpkgs.nixlore.dev>
In-Reply-To: <88645.rc429560260@nixpkgs.nixlore.dev>
References: <88645@nixpkgs.nixlore.dev> <88645.rc429560260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88645#discussion_r429568363
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper clang chez ];
> +  buildInputs = [ chez ];
> +
> +  prePatch = ''
> +    patchShebangs --build tests
> +
> +    # Do not run tests as part of the build process
> +    substituteInPlace bootstrap.sh --replace "make test" "# make test"

I added an upstream feature request to separate building from testing: https://github.com/idris-lang/Idris2/issues/125
