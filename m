From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 03:42:25 +0000
Message-ID: <213222.rc1090149399@nixpkgs.nixlore.dev>
In-Reply-To: <213222.patch.d20823ea511c@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.patch.d20823ea511c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090149399
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sail/default.nix b/pkgs/development/ocaml-modules/sail/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  nativeBuildInputs = [ base64 omd menhir ott linenoise dune-site pprint makeWrapper ];
> +
> +  propagatedBuildInputs = [ lem z3 linksem num ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    rm -r aarch*  # Remove code derived from non-bsd2 arm spec
> +    rm -r snapshots  # Some of this might be derived from stuff in the aarch dir, it builds fine without it

Why not define it un preBuild hook ? since you rewrite a part of buildDunePackage
