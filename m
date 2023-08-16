From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Wed, 16 Aug 2023 13:33:31 +0000
Message-ID: <249297.rc1295906979@nixpkgs.nixlore.dev>
In-Reply-To: <249297.rc1295852142@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.rc1295852142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1295906979
X-GitHub-Login: Avaq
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

I guess this means that this should've already been added in the very first commit, right? Because there's already a supported darwin system there.
