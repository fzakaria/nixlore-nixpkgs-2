From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optionally install training data with libpostal
Date: Sun, 02 Jul 2023 20:00:14 +0000
Message-ID: <240179.rc1249739387@nixpkgs.nixlore.dev>
In-Reply-To: <240179.patch.95d91ecfa786@nixpkgs.nixlore.dev>
References: <240179@nixpkgs.nixlore.dev> <240179.patch.95d91ecfa786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240179#discussion_r1249739387
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpostal/default.nix b/pkgs/development/libraries/libpostal/default.nix
> @@ -11,18 +11,50 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-gQTD2LQibaB2TK0SbzoILAljAGExURvDcF3C/TfDXqk=";
>    };
>  
> +  languageClassifier = fetchzip {
> +    url =
> +      "https://github.com/openvenues/libpostal/releases/download/v1.0.0/language_classifier.tar.gz";

Could maybe add a comment about where these versions come from (`versions/language_classifier` in the main repo). Took me a moment to work out why they don't match the main package version.
