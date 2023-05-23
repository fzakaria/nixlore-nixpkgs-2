From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyperscan: init at 0.2.2
Date: Tue, 23 May 2023 11:16:56 +0000
Message-ID: <232314.rc1202109177@nixpkgs.nixlore.dev>
In-Reply-To: <232314.patch.9da29bf60b0e@nixpkgs.nixlore.dev>
References: <232314@nixpkgs.nixlore.dev> <232314.patch.9da29bf60b0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232314#discussion_r1202109177
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyperscan/default.nix b/pkgs/development/python-modules/pyperscan/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "pyperscan";
> +    rev = "v${version}";
> +    hash = "sha256-ioNGEmWy+lEzazF1RzMFS06jYLNYll3QSlWAF0AoU7Y=";
> +  };
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;
> +  };

I am not sure, what is the best practice in nixpkgs. I see 32 examples for `importCargoLock` but 81 for `fetchCargoTarball`
