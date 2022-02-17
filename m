From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uniffi-bindgen: init at 0.17.0
Date: Thu, 17 Feb 2022 20:57:06 +0000
Message-ID: <159617.rc809460761@nixpkgs.nixlore.dev>
In-Reply-To: <159617.rc809437223@nixpkgs.nixlore.dev>
References: <159617@nixpkgs.nixlore.dev> <159617.rc809437223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159617#discussion_r809460761
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/uniffi-bindgen/default.nix b/pkgs/development/tools/uniffi-bindgen/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  cargoPatches = [ ./cargo-lock.patch ];
> +  cargoHash = "sha256-Fw+yCAI32NdFKJGPuNU6t0FiEfohoVD3VQfInNJuooI=";
> +
> +  cargoBuildFlags = [ "-p uniffi_bindgen" ];
> +  cargoTestFlags = [ "-p uniffi_bindgen" ];
> +  nativeBuildInputs = [ pkg-config makeWrapper ];

Thanks! I removed it and also removed `libiconv` as well, as that is already added as `buildInput` in `buildRustPackage`.
