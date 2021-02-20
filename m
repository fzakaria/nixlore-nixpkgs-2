From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrustc: init at 0.9
Date: Sat, 20 Feb 2021 22:30:22 +0000
Message-ID: <113817.rc579717820@nixpkgs.nixlore.dev>
In-Reply-To: <113817.patch.7240692249fe@nixpkgs.nixlore.dev>
References: <113817@nixpkgs.nixlore.dev> <113817.patch.7240692249fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113817#discussion_r579717820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
> @@ -0,0 +1,152 @@
> [...]
> +      echo "building $crate"
> +      minicargo ${rustcDir}/src/vendor/$crate \
> +        --vendor-dir ${rustcDir}/src/vendor \
> +        --output-dir output/cargo-build -L output/
> +    done
> +
> +    echo minicargo.mk: rustc
> +    make -f minicargo.mk "''${flagsArray[@]}" output/rustc

Is this using NIX_BUILD_CORES?
