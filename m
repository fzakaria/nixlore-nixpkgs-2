From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 30 Jan 2024 01:04:25 +0000
Message-ID: <251687.rc1470445585@nixpkgs.nixlore.dev>
In-Reply-To: <251687.patch.5f020a4166ea@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.patch.5f020a4166ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1470445585
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  dontNpmInstall = true;
> +  installPhase = ''
> +    runHook preInstall
> +
> +    out_cryptpad="$out/lib/node_modules/cryptpad"
> +
> +    mkdir -p "$out_cryptpad"
> +    cp -r . "$out_cryptpad"

Did you maybe just miss running `npm run install:components` in `postInstall`? If so, rewriting the whole `installPhase` seems a tad bit excessive.
