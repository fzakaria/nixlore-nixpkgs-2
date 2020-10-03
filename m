From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix picard crash: use consistent qt5 version
Date: Sat, 03 Oct 2020 21:36:08 +0000
Message-ID: <99465.rc499183715@nixpkgs.nixlore.dev>
In-Reply-To: <99465.rc499141701@nixpkgs.nixlore.dev>
References: <99465@nixpkgs.nixlore.dev> <99465.rc499141701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99465#discussion_r499183715
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
> @@ -1,16 +1,18 @@
> -{ stdenv, python3Packages, fetchFromGitHub, gettext, chromaprint, qt5
> +{ stdenv, fetchFromGitHub, gettext, chromaprint, qt5 # general deps
> +, buildPythonApplication, mutagen, discid, dateutil  # python deps
> +, pyqt5 ? null, pyqt5_with_qtmultimedia ? null       # optional python deps
>  , enablePlayback ? true
>  , gst_all_1
> -}:
> +}@args:

Ok. I'm using pythonPackages now. This refers always to the current python in a python derivation (called with `python*.callPackages`, while python3Packages is inherited from the global scope.
