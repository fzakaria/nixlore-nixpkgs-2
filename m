From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Thu, 21 Nov 2024 21:16:58 +0000
Message-ID: <237540.rc1852918656@nixpkgs.nixlore.dev>
In-Reply-To: <237540.r2452750543@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev> <237540.r2452750543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1852918656
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -357,6 +357,13 @@ with pkgs;
> [...]
>  
> +  prism-model-checker-unwrapped = callPackage ../by-name/pr/prism-model-checker-unwrapped/package.nix {
> +      java = openjdk17;
> +      # makefile hardcodes gcc for darwin
> +      stdenv = if stdenv.hostPlatform.isDarwin then gccStdenv else stdenv;
> +  };
> +  prism-model-checker = callPackage ../by-name/pr/prism-model-checker/package.nix { java = openjdk17; };
> +

Avoid adding new stuff in `all-packages.nix`. Just import `openjdk17` in both derivs and  move the stdenv logic into a let-in in `-unwrapped`
