From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hase: init at unstable-2020-10-06
Date: Sat, 11 Mar 2023 20:35:36 +0000
Message-ID: <220664.rc1133144657@nixpkgs.nixlore.dev>
In-Reply-To: <220664.rc1133114402@nixpkgs.nixlore.dev>
References: <220664@nixpkgs.nixlore.dev> <220664.rc1133114402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220664#discussion_r1133144657
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sparrow3d/default.nix b/pkgs/development/libraries/sparrow3d/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    hash = "sha256-28j5nbTYBrMN8BQ6XrTlO1D8Viw+RiT3MAl99BAbhR4=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  propagatedBuildInputs = [

changing `propagatedBuildInputs` to `buildInputs` here causes `nix buld '.#hase'` to fail with:
```
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Package sdl was not found in the pkg-config search path.
Perhaps you should add the directory containing `sdl.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sdl', required by 'sparrow3d', not found
```
sparrow both links to sdl and when a project like Hase `#include <sparrow3d.h>`s that in turn `#include <SDL.h>`s. i think `propagatedBuildInputs` is the solution here, though maybe the sparrow3d.pc pkg-config file could `-Isystem ${sdl.dev}/include/SDL` & friends as an alternative, if you think that's better?
