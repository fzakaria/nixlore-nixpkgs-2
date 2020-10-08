From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Thu, 08 Oct 2020 21:58:55 +0000
Message-ID: <95542.rc502036163@nixpkgs.nixlore.dev>
In-Reply-To: <95542.rc492471741@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev> <95542.rc492471741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#discussion_r502036163
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/sysroot/default.nix b/pkgs/build-support/rust/sysroot/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    buildPackages.python3 buildPackages.python3.pkgs.toml
> +  ];
> +
> +  unpackPhase = ''
> +    python3 ${./cargo.py}
> +  '';
> +
> +  RUSTC_SRC = rustPlatform.rustcSrc;

Oh, no, it still needs `./tools` in rustSrc. I've pushed code that adds it back again. I'll look into the size of `./tools` so we can decide if we want to add it to the existing nixpkgs rustSrc
