From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: factor out setting up .cargo/config to cargoSetupHook
Date: Tue, 09 Feb 2021 11:14:04 +0000
Message-ID: <112500.rc572798823@nixpkgs.nixlore.dev>
In-Reply-To: <112500.rc572787293@nixpkgs.nixlore.dev>
References: <112500@nixpkgs.nixlore.dev> <112500.rc572787293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112500#discussion_r572798823
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7802,7 +7802,10 @@ in {
>  
>    toggl-cli = callPackage ../development/python-modules/toggl-cli { };
>  
> -  tokenizers = disabledIf (!isPy3k) (toPythonModule (callPackage ../development/python-modules/tokenizers { }));
> +  tokenizers = disabledIf (!isPy3k) (toPythonModule (callPackage ../development/python-modules/tokenizers {
> +    inherit (pkgs.rustPlatform) cargoSetupHook fetchCargoTarball;

I removed this in favor of using `rustPlatform` in the derivation itself.
