From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: factor out setting up .cargo/config to cargoSetupHook
Date: Tue, 09 Feb 2021 13:09:15 +0000
Message-ID: <112500.rc572870047@nixpkgs.nixlore.dev>
In-Reply-To: <112500.patch.d083f412fa51@nixpkgs.nixlore.dev>
References: <112500@nixpkgs.nixlore.dev> <112500.patch.d083f412fa51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112500#discussion_r572870047
X-GitHub-Login: FRidh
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

With `fetchCargoTarball` we need to pass another attribute. Not important for this PR though.
