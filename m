From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iosevka{,-bin}: 15.5.2 -> 15.6.3
Date: Tue, 16 Aug 2022 09:39:55 +0000
Message-ID: <185824.rc946553480@nixpkgs.nixlore.dev>
In-Reply-To: <185824.patch.83519fe97684@nixpkgs.nixlore.dev>
References: <185824@nixpkgs.nixlore.dev> <185824.patch.83519fe97684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185824#discussion_r946553480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
> @@ -55,21 +55,25 @@ let
> [...]
> +  nodeIosevka = (import ./node-composition.nix {
> +    inherit pkgs nodejs;
> +    inherit (stdenv.hostPlatform) system;
> +  }).package.override {
> +    src = fetchFromGitHub {
> +      owner = "be5invis";
> +      repo = "Iosevka";
> +      rev = "v15.6.3";

This shouldn't be hardcoded here
