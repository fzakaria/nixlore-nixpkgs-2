From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 09 Dec 2021 22:03:35 +0000
Message-ID: <124556.rc766189629@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc766178370@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc766178370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r766189629
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -606,11 +606,20 @@ in
> [...]
> +          --replace " @CC@ " " ${cc}/bin/cc ${san} "
> +      '';
> +    in
> +      makeSetupHook { deps = [ dieHook ]; } script;
> +  in
> +    lib.makeOverridable f {
> +      cc = gcc;
> +      sanitizers = [ "undefined" "address" ];

Please leave them enabled by default. I prefer having sanitizers explode loudly instead of having the program doing wild things in case we have undefined behavior triggered in a raw c program. Users who really want to squeeze the last bit performance can still consciously disable this.
