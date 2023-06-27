From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia-{sqv,sqop}: init at {1.1.0,0.28.0}
Date: Tue, 27 Jun 2023 10:13:53 +0000
Message-ID: <240076.rc1243497828@nixpkgs.nixlore.dev>
In-Reply-To: <240076.patch.0319830a85a5@nixpkgs.nixlore.dev>
References: <240076@nixpkgs.nixlore.dev> <240076.patch.0319830a85a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240076#discussion_r1243497828
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia-sqv/default.nix b/pkgs/tools/security/sequoia-sqv/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildInputs = [
> +    nettle
> +  ];
> +
> +  # Install shell completion files
> +  postInstall = ''
> +    make PREFIX=$out install
> +  '';

this causes the install phase to completely rebuild everything that was built in the build phase. see `nix log /nix/store/his5anch2jgm1cvxa15p530n9bcys9q1-sequoia-sqv-1.1.0` if you still have the result cached.

i think _maybe_ this goes away if you invoke make with `CARGO_TARGET_DIR=<something>` so that the Makefile knows about the stuff that nix built in the buildPhase. probably `CARGO_FLAGS` has to match too if you do that. might be simpler to just use normal `stdenv.mkDerivation` and let the upstream Makefile handle all the phases.
