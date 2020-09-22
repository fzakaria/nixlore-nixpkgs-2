From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Tue, 22 Sep 2020 04:46:38 +0000
Message-ID: <95542.rc492471741@nixpkgs.nixlore.dev>
In-Reply-To: <95542.patch.512458c68a18@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev> <95542.patch.512458c68a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#discussion_r492471741
X-GitHub-Login: Mic92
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

Cool. so this works now without `./tools`?
