From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faq: init at unstable-2022-01-09
Date: Tue, 04 Jul 2023 06:57:00 +0000
Message-ID: <170286.rc1251578095@nixpkgs.nixlore.dev>
In-Reply-To: <170286.patch.b6defcaf9591@nixpkgs.nixlore.dev>
References: <170286@nixpkgs.nixlore.dev> <170286.patch.b6defcaf9591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170286#discussion_r1251578095
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/faq/default.nix b/pkgs/development/tools/faq/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +  vendorSha256 = "sha256-731eINkboZiuPXX/HQ4r/8ogLedKBWx1IV7BZRKwU3A";
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    export NIX_LDFLAGS="$NIX_LDFLAGS -L${pkgs.jq.lib}/lib -L${pkgs.oniguruma}/lib"
> +    cp ${pkgs.jq.dev}/include/*.h ./internal/jq

Are you sure this is needed? Upstram doesn't do anything like that in `Makefile` or in the README.. Try to keep `jq` as is in the `buildInputs`, and use the default `buildPhase` of `buildGoModule`.
