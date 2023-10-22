From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: fix -mtune= validation, add ARM, add fallbacks
Date: Sun, 22 Oct 2023 08:07:56 +0000
Message-ID: <205091.rc1367858828@nixpkgs.nixlore.dev>
In-Reply-To: <205091.patch.fe0455776c64@nixpkgs.nixlore.dev>
References: <205091@nixpkgs.nixlore.dev> <205091.patch.fe0455776c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205091#discussion_r1367858828
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -102,6 +115,48 @@ let
> [...]
> +  # Clang does not support as many `-mtune=` values as gcc does;
> +  # this function will return the best possible approximation of the
> +  # provided `-mtune=` value, or `null` if none exists.
> +  findBestTuneApproximation = tune:
> +    let guess = if isClang
> +                then {
> +                  # clang does not tune for big.LITTLE chips
> +                  "cortex-a72.cortex-a53" = "cortex-a53";

Wouldn't you want to fall back to optimising for the big cores in that case? If the LITTLE cores lose a bit of performance, that's usually manageable but a performance loss on big cores is never a good thing, especially given that there are CPUs without any LITTLE cores (think cloud).
