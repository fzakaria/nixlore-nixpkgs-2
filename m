From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evolution-data-server: enable phone number support
Date: Sat, 13 Mar 2021 04:12:22 +0000
Message-ID: <115123.rc593557485@nixpkgs.nixlore.dev>
In-Reply-To: <115123.patch.be6d79d83f07@nixpkgs.nixlore.dev>
References: <115123@nixpkgs.nixlore.dev> <115123.patch.be6d79d83f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115123#discussion_r593557485
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/folks/default.nix b/pkgs/development/libraries/folks/default.nix
> @@ -42,6 +43,16 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = [
> +    # Fix tests with e-d-s linked with libphonenumber support
> +    # https://gitlab.gnome.org/GNOME/folks/merge_requests/40
> +    (fetchpatch {
> +      url = "https://gitlab.gnome.org/GNOME/folks/commit/6d443480a137f6a6ff345b21bf3cb31066eefbcd.patch";
> +      sha256 = "D/Y2g12TT0qrcH+iJ2umu4Hmp0EJ3Hoedh0H3aWI+HY=";
> +    })
> +    ./folks-eds-test-timeout.patch

We should probably do https://gitlab.gnome.org/GNOME/folks/commit/9ada540e2c899b0d06d7183e54c87e7ab24a6fd3 instead.
