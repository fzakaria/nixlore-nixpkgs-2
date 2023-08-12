From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Sat, 12 Aug 2023 03:38:10 +0000
Message-ID: <197478.rc1292030942@nixpkgs.nixlore.dev>
In-Reply-To: <197478.patch.cefb386e7813@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev> <197478.patch.cefb386e7813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#discussion_r1292030942
X-GitHub-Login: winterqt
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

I don't think it should go here, but can you add a similar note about why the tests would break in the future (referencing the conversations we've had here + the upstream issue I filed)?
