From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmidi: 234 -> 2.0.2
Date: Fri, 18 Feb 2022 16:16:57 +0000
Message-ID: <160614.rc810145767@nixpkgs.nixlore.dev>
In-Reply-To: <160614.rc810144526@nixpkgs.nixlore.dev>
References: <160614@nixpkgs.nixlore.dev> <160614.rc810144526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160614#discussion_r810145767
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/portmidi/default.nix b/pkgs/development/libraries/portmidi/default.nix
> @@ -1,66 +1,27 @@
> [...]
> -    (fetchurl {
> -      url = "https://raw.github.com/Rogentos/argent-gentoo/master/media-libs/portmidi/files/portmidi-217-cmake-libdir-java-opts.patch";
> -      sha256 = "1jbjwan61iqq9fqfpq2a4fd30k3clg7a6j0gfgsw87r8c76kqf6h";
> -    })
> -  ] ++ lib.optionals stdenv.isDarwin [
> -    # Remove hardcoded variables so we can set them properly
> -    ./remove-darwin-variables.diff
> +  patches = lib.optionals stdenv.isDarwin [

This only affects 1 macos specific file. Could do this to be safe though
