From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midisheetmusic: fix tests, migrate to by-name, remove dependencies on dotnetPackages
Date: Tue, 27 May 2025 16:23:16 +0000
Message-ID: <257489.rc2109648321@nixpkgs.nixlore.dev>
In-Reply-To: <257489.rc2109143781@nixpkgs.nixlore.dev>
References: <257489@nixpkgs.nixlore.dev> <257489.rc2109143781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257489#discussion_r2109648321
X-GitHub-Login: GGG-KILLER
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

I don't remember whoever brought it up in a PR of mine but it is advice I've been following ever since.

Using `finalAttrs.version` instead of `rec`/`let in` is advised against because it introduces an "`.override` trap" where the user overrides the version and thinks things changed because `src.url` has changed, however because `src.hash` is the same, nothing new is downloaded (which I'd actually consider a bug on its own but that's a whole different can of worms). This issue seems to have been first brought up in #310373.

However, standardization is pending on #315337, so I believe blocking PRs based on this is unnecessary as there's no official guidance nor consensus on it. So I'd leave it up to @mdarocha whether they think it's significant enough to change or not.
