From: "danielphan2003" <danielphan2003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] asusctl: init and nixos/asusd: init
Date: Sun, 31 Jul 2022 16:13:56 +0000
Message-ID: <146751.rc934008419@nixpkgs.nixlore.dev>
In-Reply-To: <146751.patch.fe66bef6f92b@nixpkgs.nixlore.dev>
References: <146751@nixpkgs.nixlore.dev> <146751.patch.fe66bef6f92b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146751#discussion_r934008419
X-GitHub-Login: danielphan2003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/asusctl/default.nix b/pkgs/os-specific/linux/asusctl/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    # target/release. We'll create target/release to be compatible with Makefile.
> +    substituteInPlace Makefile \
> +      --replace "./target/release/" "./target/${rust.toRustTargetSpec stdenv.hostPlatform}/release/"
> +  '';
> +
> +  installPhase = ''
> +    make install DESTDIR="$out" prefix=""
> +  '';

buildRustPackage can copy all the build artifacts to `$out/bin`, so you can set `INSTALL_PROGRAM=true` without having to patch Makefile, and without depending on `rust` and `stdenv`.

Not really needed, but `INSTALL_DATA="install -D -m 0444"` would be nicer since you can't directly write to a nix path anyway.
