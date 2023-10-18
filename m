From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Wed, 18 Oct 2023 10:38:40 +0000
Message-ID: <250633.rc1363646746@nixpkgs.nixlore.dev>
In-Reply-To: <250633.rc1362748831@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.rc1362748831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1363646746
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -1,75 +1,38 @@
> [...]
>  
> +let
> +  base = callPackage ./base.nix { };
> +in
>  stdenv.mkDerivation rec {
> -  pname = "horizon-eda";
> -  version = "2.5.0";
> +  inherit (base) pname version src meta CASROOT;

Crowded files are quite common.A bunch of `++ lib.optionals enablePython [...]` could be the way to go.
 
The important difference is the make flags, which can be conditioned on `enablePython`.
Considering the base horizon-eda is now _not_ built when building the python module, the flag `enablePython` is IMO better named `buildPythonModule`, as it also disables the normal build.

Sorry to put you through this back-and-forth
