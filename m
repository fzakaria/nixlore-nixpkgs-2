From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Sun, 27 Mar 2022 00:46:50 +0000
Message-ID: <153255.rc835829056@nixpkgs.nixlore.dev>
In-Reply-To: <153255.rc798058974@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev> <153255.rc798058974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#discussion_r835829056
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

`--no-deps` is already used e.g. for source-based opencv when packaging a wheel; I wouldn't treat setuptools as the ultimate source of truth about dependencies anyway, and if there is a testsuite you run later, I'd think it's tolerable to skip pip's dependency check
