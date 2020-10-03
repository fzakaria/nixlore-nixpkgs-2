From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix picard crash: use consistent qt5 version
Date: Sat, 03 Oct 2020 18:54:46 +0000
Message-ID: <99465.rc499172819@nixpkgs.nixlore.dev>
In-Reply-To: <99465.rc499141701@nixpkgs.nixlore.dev>
References: <99465@nixpkgs.nixlore.dev> <99465.rc499141701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99465#discussion_r499172819
X-GitHub-Login: samueldr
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

Use `python3Packages` in the inputs, otherwise I'm not sure `.override` can work. \[citation needed\]
