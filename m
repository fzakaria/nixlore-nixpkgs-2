From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wamr: init at 1.2.2
Date: Mon, 22 May 2023 17:56:42 +0000
Message-ID: <230388.rc1200850026@nixpkgs.nixlore.dev>
In-Reply-To: <230388.rc1200843599@nixpkgs.nixlore.dev>
References: <230388@nixpkgs.nixlore.dev> <230388.rc1200843599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230388#discussion_r1200850026
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wamr/default.nix b/pkgs/development/interpreters/wamr/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  sourceRoot = "source/product-mini/platforms/linux";
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp iwasm $out/bin
> +    runHook postInstall
> +  '';

You are right; it was failing before here. Maybe it was related to the version -- today I just updated this PR to point to 1.2.2 instead of 1.2.1, maybe 1.2.1 had an issue when doing make install. Either way, much better. I'm getting rid of that.

About the include, I think I can iterate on that as well as on more platforms.
