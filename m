From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Tue, 15 Aug 2023 09:00:58 +0000
Message-ID: <249297.rc1294352216@nixpkgs.nixlore.dev>
In-Reply-To: <249297.patch.e8036dd191c1@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.patch.e8036dd191c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1294352216
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    openssl_1_1
> +    zlib
> +    setuptools # TODO: Why is this needed?

I'm not sure why, but without this addition, the build step was failing with a "setuptools not found" kind of error. Isn't setuptools available by default in `buildPythonPackage`?
