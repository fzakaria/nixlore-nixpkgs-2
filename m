From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midisheetmusic: fix tests, migrate to by-name, remove dependencies on dotnetPackages
Date: Tue, 27 May 2025 14:32:23 +0000
Message-ID: <257489.rc2109369221@nixpkgs.nixlore.dev>
In-Reply-To: <257489.rc2109143781@nixpkgs.nixlore.dev>
References: <257489@nixpkgs.nixlore.dev> <257489.rc2109143781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257489#discussion_r2109369221
X-GitHub-Login: corngood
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

Or `let` or `rec` I suppose.  @GGG-KILLER I think you were the one who brought this up the last time I saw it on a review, but I don't recall what package it was for.  What do you think?

I think in this case it's not much of a practical problem, because changing the version will change `src.name`.  With other fetchers (or if the url was like `${finalAttrs.version}/src.tar.gz`, you can run into the problem where `src` still ends up pointing to the old version.
