From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: improve cargoHash instructions
Date: Fri, 10 Feb 2023 18:26:06 +0000
Message-ID: <215661.rc1103088321@nixpkgs.nixlore.dev>
In-Reply-To: <215661.rc1102714462@nixpkgs.nixlore.dev>
References: <215661@nixpkgs.nixlore.dev> <215661.rc1102714462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215661#discussion_r1103088321
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -61,14 +61,15 @@ cargoSetupPostPatchHook() {
> [...]
>        echo "To fix the issue:"
> -      echo '1. Use "0000000000000000000000000000000000000000000000000000" as the cargoSha256 value'
> -      echo "2. Build the derivation and wait for it to fail with a hash mismatch"
> -      echo "3. Copy the 'got: sha256:' value back into the cargoSha256 field"
> +      echo '1. Use in your derivation: cargoHash = "";';
> +      echo '2. Build the derivation and wait for it to fail with a hash mismatch'
> +      echo '3. Copy the "got: sha256-XXXXXXXXX=" value back into the cargoHash field'
> +      echo '   This results in: cargoHash = "sha256-XXXXXXXXX=";'

```suggestion
      echo '3. Copy the "got: sha256-..." value back into the cargoHash field'
      echo '   You should have: cargoHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";'
```
