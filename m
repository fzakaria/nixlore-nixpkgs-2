From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.14.0 -> 0.15.0
Date: Thu, 11 Jun 2020 12:13:18 +0000
Message-ID: <90137.rc438738303@nixpkgs.nixlore.dev>
In-Reply-To: <90137.rc438736389@nixpkgs.nixlore.dev>
References: <90137@nixpkgs.nixlore.dev> <90137.rc438736389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90137#discussion_r438738303
X-GitHub-Login: Philipp-M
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

The complete `checkPhase`?

Shouldn't the tests still be executed (including the now built-in testbinaries)?
