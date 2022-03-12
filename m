From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pianotrans: init at 1.0
Date: Sat, 12 Mar 2022 13:33:36 +0000
Message-ID: <163568.rc825302413@nixpkgs.nixlore.dev>
In-Reply-To: <163568@nixpkgs.nixlore.dev>
References: <163568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163568#discussion_r825302413
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pianotrans/default.nix b/pkgs/development/python-modules/pianotrans/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, fetchFromGitHub
> +, piano-transcription-inference
> +, pytorch
> +, tkinter
> +, ffmpeg
> +}:
> +
> +buildPythonPackage rec {

This should probably be `buildPythonApplication` and live outside of `python-modules` and instead live in `pkgs/applications` somewhere.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function-buildpythonapplication-function
