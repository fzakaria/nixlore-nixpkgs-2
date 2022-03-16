From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-ld: init at 1.0.0 + nixos module
Date: Wed, 16 Mar 2022 20:26:52 +0000
Message-ID: <164260.rc828416851@nixpkgs.nixlore.dev>
In-Reply-To: <164260.patch.a98ea7e6f874@nixpkgs.nixlore.dev>
References: <164260@nixpkgs.nixlore.dev> <164260.patch.a98ea7e6f874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164260#discussion_r828416851
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nix-ld/default.nix b/pkgs/os-specific/linux/nix-ld/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      basename $(< ${stdenv.cc}/nix-support/dynamic-linker) > $out/nix-support/ld-name
> +    '';
> +
> +    passthru.tests.nix-ld = nixosTests.nix-ld;
> +    passthru.ldPath = let
> +      libDir = if stdenv.system == "x86_64-linux" ||
> +                  stdenv.system == "mips64-linux" ||
> +                  stdenv.system == "powerpc64le-linux"

does aarch64 not use the /lib64 prefix?
