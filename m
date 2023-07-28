From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hnswlib: init at 0.7.0
Date: Fri, 28 Jul 2023 08:20:25 +0000
Message-ID: <245828.rc1277256440@nixpkgs.nixlore.dev>
In-Reply-To: <245828.rc1277109239@nixpkgs.nixlore.dev>
References: <245828@nixpkgs.nixlore.dev> <245828.rc1277109239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245828#discussion_r1277256440
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hnswlib/default.nix b/pkgs/development/libraries/hnswlib/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    ${python.interpreter} update_gen_data.py
> +    popd
> +  '';
> +
> +  # this is a header only library so that we don't need to build it
> +  dontUseCmakeConfigure = !finalAttrs.doCheck;
> +
> +  dontBuild = !finalAttrs.doCheck;

When the `cmakeConfigurePhase` runs with `doCheck = true`, we want it to run `make` in buildPhase with the Makefile that cmake generated. Otherwise, we don't want it to run `make` because it will try to use the [Makefile](https://github.com/nmslib/hnswlib/blob/359b2ba87358224963986f709e593d799064ace6/Makefile#L1) in the repository.
