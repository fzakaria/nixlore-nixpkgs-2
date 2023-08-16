From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Wed, 16 Aug 2023 15:55:06 +0000
Message-ID: <249297.rc1296121301@nixpkgs.nixlore.dev>
In-Reply-To: <249297.rc1295852142@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.rc1295852142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1296121301
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  } // hashAndPlatform);
> +in
> +buildPythonPackage {
> +  inherit pname version format src;
> +
> +  disabled = pythonOlder "3.9" || pythonAtLeast "3.11";
> +
> +  nativeBuildInputs = lib.optionals stdenv.isx86_64 [

In NixOS, we need to use `patchelf` to patch the hardcoded library paths of the binary.
