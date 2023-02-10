From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: improve cargoHash instructions
Date: Fri, 10 Feb 2023 12:31:54 +0000
Message-ID: <215661.rc1102713436@nixpkgs.nixlore.dev>
In-Reply-To: <215661.patch.eaa412c15c73@nixpkgs.nixlore.dev>
References: <215661@nixpkgs.nixlore.dev> <215661.patch.eaa412c15c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215661#discussion_r1102713436
X-GitHub-Login: winterqt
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

Not sure what verbiage would be better here (maybe my suggestion is worse), I'll let others weigh in.

```suggestion
      echo '1. Set cargoHash to an empty string, or lib.fakeHash';
```
