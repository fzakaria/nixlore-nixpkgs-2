From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] silice: init at unstable-2022-08-05
Date: Fri, 12 Aug 2022 20:56:08 +0000
Message-ID: <185308.rc944850093@nixpkgs.nixlore.dev>
In-Reply-To: <185308.rc939253618@nixpkgs.nixlore.dev>
References: <185308@nixpkgs.nixlore.dev> <185308.rc939253618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185308#discussion_r944850093
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/silice/default.nix b/pkgs/development/compilers/silice/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    make install
> +    mkdir -p $out/src
> +    cp -ar ../{bin,frameworks,lib} $out/
> +    cp -ar ../src/libs $out/src/
> +  '';

Turns out the `src` subdirectory is not needed at all for the silice.tests that we run.
