From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: improve cargoHash instructions
Date: Fri, 10 Feb 2023 12:48:29 +0000
Message-ID: <215661.rc1102730291@nixpkgs.nixlore.dev>
In-Reply-To: <215661.rc1102713436@nixpkgs.nixlore.dev>
References: <215661@nixpkgs.nixlore.dev> <215661.rc1102713436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215661#discussion_r1102730291
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -61,14 +61,15 @@ cargoSetupPostPatchHook() {
> [...]
>        echo
>        echo "Cargo.lock is not the same in $cargoDepsCopy"
>        echo
>        echo "To fix the issue:"
> -      echo '1. Use "0000000000000000000000000000000000000000000000000000" as the cargoSha256 value'
> -      echo "2. Build the derivation and wait for it to fail with a hash mismatch"
> -      echo "3. Copy the 'got: sha256:' value back into the cargoSha256 field"
> +      echo '1. Use in your derivation: cargoHash = "";';

I like to make it concrete with an example. I can also refer to lib.fakeHash, but that can throws people off (`lib` undefined?!)
