From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add espeakup and pyttsx3 packages
Date: Sun, 10 Apr 2022 07:06:34 +0000
Message-ID: <168089.rc846726882@nixpkgs.nixlore.dev>
In-Reply-To: <168089.patch.7f18336a7b96@nixpkgs.nixlore.dev>
References: <168089@nixpkgs.nixlore.dev> <168089.patch.7f18336a7b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168089#discussion_r846726882
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyttsx3/default.nix b/pkgs/development/python-modules/pyttsx3/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, python3Packages, buildPythonPackage, espeak-ng, ffmpeg}:

Unlike top-level packages, Python packages in `pkgs/development/python-modules` should get dependencies from the `python3.pkgs` scope as arguments directly – that means do not pass `python3Packages` here.
