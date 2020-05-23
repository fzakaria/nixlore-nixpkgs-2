From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: init at version 0.2.0-840e020
Date: Sat, 23 May 2020 16:36:45 +0000
Message-ID: <88645.rc429560260@nixpkgs.nixlore.dev>
In-Reply-To: <88645.patch.074c9cbe1cd4@nixpkgs.nixlore.dev>
References: <88645@nixpkgs.nixlore.dev> <88645.patch.074c9cbe1cd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88645#discussion_r429560260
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

I added this because the build script of Idris2 does an automatic test. As far as I can tell, it's not common to run tests after builds, so I deactivated them.

I havn't found a good way to reproduce the test command as a separate phase, since it [depends on a few paths](https://github.com/idris-lang/Idris2/blob/e7d27bc46a8f4c12094732f38e566375812f18a6/bootstrap.sh#L49) that seem only to be available in the script.

I wanted to keep this derivation as close to the intended build process, since I suspect it's going to change, and I don't want to spend a lot of time rewriting this derivation every-time it happens.

Any suggestions welcome.
