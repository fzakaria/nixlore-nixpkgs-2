From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Sat, 11 May 2024 09:24:54 +0000
Message-ID: <251687.rc1597408604@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1470445585@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1470445585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1597408604
X-GitHub-Login: martinetd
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

Thanks for the pointer to install:components, that installs in the build tree so it still requires some kludging but it's better than the `ln -s ../node_modules www/components`  I had before.

Also fixed to use postInstall
