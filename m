From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] silice: init at unstable-2022-08-05
Date: Sat, 06 Aug 2022 17:33:24 +0000
Message-ID: <185308.rc939554158@nixpkgs.nixlore.dev>
In-Reply-To: <185308.rc939253618@nixpkgs.nixlore.dev>
References: <185308@nixpkgs.nixlore.dev> <185308.rc939253618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185308#discussion_r939554158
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

These pathes are not where Silice expects its src.
