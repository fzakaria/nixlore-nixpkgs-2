From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midisheetmusic: fix tests, migrate to by-name, remove dependencies on dotnetPackages
Date: Tue, 27 May 2025 13:42:09 +0000
Message-ID: <257489.rc2109233302@nixpkgs.nixlore.dev>
In-Reply-To: <257489.rc2109143781@nixpkgs.nixlore.dev>
References: <257489@nixpkgs.nixlore.dev> <257489.rc2109143781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257489#discussion_r2109233302
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/midisheetmusic/package.nix b/pkgs/by-name/mi/midisheetmusic/package.nix
> @@ -3,26 +3,44 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "midisheetmusic";
> -  inherit version;
> +  version = "2.6";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/midisheetmusic/MidiSheetMusic-${version}-linux-src.tar.gz";
> +    url = "mirror://sourceforge/midisheetmusic/MidiSheetMusic-${finalAttrs.version}-linux-src.tar.gz";

so if I understand correctly, it'd be better if the version number was hardcoded in the url?
