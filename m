From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evolution-data-server: enable phone number support
Date: Sat, 13 Mar 2021 23:55:44 +0000
Message-ID: <115123.rc593817131@nixpkgs.nixlore.dev>
In-Reply-To: <115123.rc593557485@nixpkgs.nixlore.dev>
References: <115123@nixpkgs.nixlore.dev> <115123.rc593557485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115123#discussion_r593817131
X-GitHub-Login: Pacman99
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

bumped the multiplier to 4, because it timed out on my server. I would like to just disable the time out, but I don't think that's a feature with the current meson version.
