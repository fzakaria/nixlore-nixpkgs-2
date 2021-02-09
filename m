From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: factor out setting up .cargo/config to cargoSetupHook
Date: Tue, 09 Feb 2021 14:31:33 +0000
Message-ID: <112500.rc572931591@nixpkgs.nixlore.dev>
In-Reply-To: <112500.rc572870047@nixpkgs.nixlore.dev>
References: <112500@nixpkgs.nixlore.dev> <112500.rc572870047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112500#discussion_r572931591
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -0,0 +1,84 @@
> [...]
> +      echo "ERROR: cargoSha256 is out of date"
> +      echo
> +      echo "Cargo.lock is not the same in $cargoDepsCopy"
> +      echo
> +      echo "To fix the issue:"
> +      echo '1. Use "0000000000000000000000000000000000000000000000000000" as the cargoSha256 value'
> +      echo "2. Build the derivation and wait for it to fail with a hash mismatch"
> +      echo "3. Copy the 'got: sha256:' value back into the cargoSha256 field"

Hmpf, good point. We could change `fetchCargoTarball` to take `cargoSha256`/`cargoHash` instead, but that would make the argument non-canonical for a fetcher.
