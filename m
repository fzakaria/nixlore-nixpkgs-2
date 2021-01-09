From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 09 Jan 2021 13:56:35 +0000
Message-ID: <108562.rc554430141@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r554430141
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -185,15 +196,25 @@ in mkDerivation rec {
>      cp test/fntests.log $out/share/octave/${pname}-${version}-fntests.log || true
>    '';
>  
> -  passthru = {
> +  passthru = rec {
> +    octave = self;
>      sitePath = "share/octave/${version}/site";
> +    sitePackages = "share/octave/octave_packages";

Is it used anywhere? Seems like a superficial path to me..
