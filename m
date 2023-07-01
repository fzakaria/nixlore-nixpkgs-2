From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flowgger: init at 0.3.1
Date: Sat, 01 Jul 2023 05:03:34 +0000
Message-ID: <240629.rc1248493299@nixpkgs.nixlore.dev>
In-Reply-To: <240629.patch.2fcb62cd72ca@nixpkgs.nixlore.dev>
References: <240629@nixpkgs.nixlore.dev> <240629.patch.2fcb62cd72ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240629#discussion_r1248493299
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flowgger/default.nix b/pkgs/tools/misc/flowgger/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, CoreServices
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "flowgger";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {

How about using `fetchCrate` here?
I don't think we need to maintain Cargo.lock ourselves with using it.
