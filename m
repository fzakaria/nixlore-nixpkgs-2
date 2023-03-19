From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpDocumentor: init at 3.3.1
Date: Sun, 19 Mar 2023 09:35:34 +0000
Message-ID: <221985.rc1141316902@nixpkgs.nixlore.dev>
In-Reply-To: <221985.patch.abce13991bb3@nixpkgs.nixlore.dev>
References: <221985@nixpkgs.nixlore.dev> <221985.patch.abce13991bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221985#discussion_r1141316902
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/phpDocumentor/default.nix b/pkgs/tools/misc/phpDocumentor/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

The `preInstall`  and `postInstall` hooks are missing.

See: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/php-packages/grumphp/default.nix
