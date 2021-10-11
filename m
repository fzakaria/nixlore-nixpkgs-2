From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simgrid: 3.28 -> 3.29 + python + clean
Date: Mon, 11 Oct 2021 15:24:56 +0000
Message-ID: <141040.rc726216786@nixpkgs.nixlore.dev>
In-Reply-To: <141040.patch.02c1160b7056@nixpkgs.nixlore.dev>
References: <141040@nixpkgs.nixlore.dev> <141040.patch.02c1160b7056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141040#discussion_r726216786
X-GitHub-Login: SuperSandro2000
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

```suggestion
  outputs = [ "out" ]
    ++ optionals buildPythonBindings [ "python" ];
```
