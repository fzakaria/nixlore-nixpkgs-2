From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] asusctl: init and nixos/asusd: init
Date: Sun, 31 Jul 2022 19:52:35 +0000
Message-ID: <146751.rc934031704@nixpkgs.nixlore.dev>
In-Reply-To: <146751.rc934008419@nixpkgs.nixlore.dev>
References: <146751@nixpkgs.nixlore.dev> <146751.rc934008419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146751#discussion_r934031704
X-GitHub-Login: bobvanderlinden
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

I'm not 100% sure which approach I liked better, but it does make sense to let `buildRustPackage` do its thing. I added a comment explaining that `make install` is only executed for the data :+1: I used `preInstall` for that so that `buildRustPackage`'s hooks is used in `installPhase`.

Nice find on `rust` and `stdenv`. I removed them, as they were indeed unused.

Thanks for the suggestions!
