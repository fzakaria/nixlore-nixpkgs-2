From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Wed, 02 Feb 2022 22:16:57 +0000
Message-ID: <153255.rc798058974@nixpkgs.nixlore.dev>
In-Reply-To: <153255@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#discussion_r798058974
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

@jonringer I can't seem to make this work as it give the error
```
ERROR: You must give at least one requirement to install (see "pip help install")
```
how can I make this work?
