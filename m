From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Fri, 18 Feb 2022 11:55:18 +0000
Message-ID: <153255.rc809933207@nixpkgs.nixlore.dev>
In-Reply-To: <153255.rc798058974@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev> <153255.rc798058974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#discussion_r809933207
X-GitHub-Login: SomeoneSerge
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

You certainly don't want to add a fake package into the `python-modules.nix`. The `python3Packages.opencv4` provides all the same modules, just the package name is different. You really want to

- Either force `pip` to stop looking for the wrong package name (maybe just `pip install --no-dependencies`?)
- Package the actual `opencv-python` wheel from pypi instead of the fake derivation. I'd rather avoid this
