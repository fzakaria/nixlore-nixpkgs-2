From: "mpoquet" <mpoquet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simgrid: 3.28 -> 3.29 + python + clean
Date: Wed, 17 Nov 2021 17:43:22 +0000
Message-ID: <141040.rc751483035@nixpkgs.nixlore.dev>
In-Reply-To: <141040.rc725844762@nixpkgs.nixlore.dev>
References: <141040@nixpkgs.nixlore.dev> <141040.rc725844762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141040#discussion_r751483035
X-GitHub-Login: mpoquet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
> @@ -18,54 +19,34 @@ in
> [...]
> -
> -  # Make it so that libsimgrid.so will be found when running programs from
> -  # the build dir.
> -  preConfigure = ''
> -    export LD_LIBRARY_PATH="$PWD/build/lib"
> -  '';
> +  outputs = ["out"]
> +    ++ optionals buildPythonBindings ["python"];

The `out` output is a store dependency of the `python` output.
My motivation to generate two outputs is to reduce the closure size of SimGrid users (e.g., [Batsim](https://framagit.org/batsim/batsim/)) that only want the C++ library and do not care about the python binding.
This setup makes this work without forcing users to recompile SimGrid with `buildPythonBindings` set to false.
