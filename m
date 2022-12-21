From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-chameleon-gnupg: init at 0.1.1
Date: Wed, 21 Dec 2022 07:59:41 +0000
Message-ID: <206997.rc1054080219@nixpkgs.nixlore.dev>
In-Reply-To: <206997.rc1053241174@nixpkgs.nixlore.dev>
References: <206997@nixpkgs.nixlore.dev> <206997.rc1053241174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206997#discussion_r1054080219
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia-chameleon-gnupg/default.nix b/pkgs/tools/security/sequoia-chameleon-gnupg/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  cargoHash = "sha256-rnZPZY4mg18Plwcrppn7a1+H6CI/A4ntQ5TsZvi6kcA=";
> +
> +  nativeBuildInputs = [ rustPlatform.bindgenHook pkg-config ];
> +  buildInputs = [ nettle ];
> +
> +  # gpgconf: error creating socket directory
> +  doCheck = false;

I think sockets don't work in Nix' sandbox, it's not so bad to disable tests due to this. We can still maintain this package.
