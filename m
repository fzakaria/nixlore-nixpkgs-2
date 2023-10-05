From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Thu, 05 Oct 2023 17:28:58 +0000
Message-ID: <212119.rc1347762845@nixpkgs.nixlore.dev>
In-Reply-To: <212119.rc1347416413@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev> <212119.rc1347416413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1347762845
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix b/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +    buildInputs = [ llvmPackages_16.clang llvmPackages_16.libllvm.dev elfutils zlib ];
> +
> +    buildPhase = ''
> +      make -C src
> +    '';
> +
> +    installPhase = ''

> Upstream's default `make install` doesn't work?

This requires a particular output directory structure to fit the `build.rs` script, thus `make install` does not work, or will need extra work. And default install brings unused files e.g. bash completition.
