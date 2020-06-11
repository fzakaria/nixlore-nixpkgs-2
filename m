From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.14.0 -> 0.15.0
Date: Thu, 11 Jun 2020 13:03:15 +0000
Message-ID: <90137.rc438764884@nixpkgs.nixlore.dev>
In-Reply-To: <90137.rc438736389@nixpkgs.nixlore.dev>
References: <90137@nixpkgs.nixlore.dev> <90137.rc438736389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90137#discussion_r438764884
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -36,16 +35,14 @@ rustPlatform.buildRustPackage rec {
> [...]
>    checkPhase = ''
>      runHook preCheck
> -    echo "Running cargo cargo test ${lib.strings.concatStringsSep " " cargoTestFlags} -- ''${checkFlags} ''${checkFlagsArray+''${checkFlagsArray[@]}}"
> -    cargo test ${lib.strings.concatStringsSep " " cargoTestFlags} -- ''${checkFlags} ''${checkFlagsArray+"''${checkFlagsArray[@]}"}
> +    echo "Running cargo cargo test -- ''${checkFlags} ''${checkFlagsArray+''${checkFlagsArray[@]}}"
> +    cargo test -- ''${checkFlags} ''${checkFlagsArray+"''${checkFlagsArray[@]}"}
>      runHook postCheck
>    '';

>the complete checkPhase?

yes, `buildRustPackage` by default sets the same checkPhase https://github.com/NixOS/nixpkgs/blob/9f648fbc95f4931d3299b73ecc02b2ddb3d74bab/pkgs/build-support/rust/default.nix#L191-L196
IIRC nushell used a custom checkPhase because `buildRustPackage` doesn't support passing arguments directly to "cargo test"
