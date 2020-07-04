From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hepmc3: 3.2.0 -> 3.2.2
Date: Sat, 04 Jul 2020 01:00:05 +0000
Message-ID: <92078.rc449725468@nixpkgs.nixlore.dev>
In-Reply-To: <92078.rc449721941@nixpkgs.nixlore.dev>
References: <92078@nixpkgs.nixlore.dev> <92078.rc449721941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92078#discussion_r449725468
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/hepmc3/default.nix b/pkgs/development/libraries/physics/hepmc3/default.nix
> @@ -3,19 +3,21 @@
>  let
>    pythonVersion = with stdenv.lib.versions; "${major python.version}${minor python.version}";
>    withPython = python != null;
> +  # ensure that root is built with the same python interpreter, as it links against numpy
> +  root_py = if withPython then root.override { inherit python; } else root;

I suppose HepMC3 links only to libRIO, which is not affected by python in any way. And `root`'s `setupHook` will set LD_LIBRARY_PATH, so hepmc might end up working with a different build of ROOT in some cases.
