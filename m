From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: fix -mtune= validation, add ARM, add fallbacks
Date: Sun, 22 Oct 2023 10:40:31 +0000
Message-ID: <205091.rc1367880671@nixpkgs.nixlore.dev>
In-Reply-To: <205091.rc1367868591@nixpkgs.nixlore.dev>
References: <205091@nixpkgs.nixlore.dev> <205091.rc1367868591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205091#discussion_r1367880671
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -102,6 +115,48 @@ let
> [...]
> +      false;
> +
> +  # Clang does not support as many `-mtune=` values as gcc does;
> +  # this function will return the best possible approximation of the
> +  # provided `-mtune=` value, or `null` if none exists.
> +  findBestTuneApproximation = tune:
> +    let guess = if isClang
> +                then {

3175b0790844657a1fa9e6f725bfe6a1ad820b62
