From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-sim: init at 0.1.2
Date: Wed, 25 Jan 2023 23:17:26 +0000
Message-ID: <212680.rc1087279112@nixpkgs.nixlore.dev>
In-Reply-To: <212680.r1270265101@nixpkgs.nixlore.dev>
References: <212680@nixpkgs.nixlore.dev> <212680.r1270265101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212680#discussion_r1087279112
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydub/default.nix b/pkgs/development/python-modules/pydub/default.nix
> @@ -21,23 +23,34 @@ buildPythonPackage rec {
> [...]
> +    # Fix codecs parsing with newer ffmpeg
> +    # https://github.com/jiaaro/pydub/pull/713
> +    (fetchpatch {
> +      url = "https://github.com/jiaaro/pydub/commit/12fac9434b48a6ca5af6ae6db155816450facdc8.patch";
> +      sha256 = "sha256-JJtnvlEL7pWxl5ICMiI3o4rW/1nbGD6mQMNCJ5XUYME=";
> +    })
> +    (substituteAll {
> +      src = ./use-absolute-paths.diff;

Patch is missing.
