From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Wed, 23 Feb 2022 20:34:35 +0000
Message-ID: <153255.rc813293778@nixpkgs.nixlore.dev>
In-Reply-To: <153255.rc798058974@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev> <153255.rc798058974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#discussion_r813293778
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opencv-python/default.nix b/pkgs/development/python-modules/opencv-python/default.nix
> @@ -0,0 +1,17 @@
> +{ lib, buildPythonPackage, opencv4, isHeadless ? false, isContrib ? false }:
> +
> +#TODO: check whether opencv is built with contrib extensions and is not truly headless
> +buildPythonPackage {
> +  inherit (opencv4) version meta;
> +  pname = "opencv${lib.optionalString isContrib "-contrib"}-python${lib.optionalString isHeadless "-headless"}";
> +  src = ./.;

> Either force `pip` to stop looking for the wrong package name (maybe just `pip install --no-dependencies`?)

I want to avoid `--no-dependencies` as it avoid checking *all* dependencies.

> Package the actual `opencv-python` wheel from pypi instead of the fake derivation. I'd rather avoid this

Frankly this would be better, as it should "simply" be a question of symlinking the correct libraries.
