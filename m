From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Wed, 16 Aug 2023 21:32:17 +0000
Message-ID: <197478.rc1296450827@nixpkgs.nixlore.dev>
In-Reply-To: <197478.rc1292030942@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev> <197478.rc1292030942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#discussion_r1296450827
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-llvm-cov/default.nix b/pkgs/development/tools/rust/cargo-llvm-cov/default.nix
> @@ -1,36 +1,59 @@
> [...]
> +  postUnpack = ''
> +    cp ${cargoLock} source/Cargo.lock
> +  '';
> +
> +  cargoSha256 = "sha256-eYNb3FJkOxwyWAs8fEyQOEqpD3Fw5tCokdh5ghO8kro=";
> +
> +  # `cargo-llvm-cov` reads these environment variables to find these binaries,
> +  # which are needed to run the tests

Done in a new commit, lmk whether what I wrote is adequate
