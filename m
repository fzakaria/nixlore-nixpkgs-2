From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: Add wrapper
Date: Fri, 07 Jul 2023 14:39:27 +0000
Message-ID: <240246.rc1255929173@nixpkgs.nixlore.dev>
In-Reply-To: <240246.rc1245524645@nixpkgs.nixlore.dev>
References: <240246@nixpkgs.nixlore.dev> <240246.rc1245524645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240246#discussion_r1255929173
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/xonsh/wrapper.nix b/pkgs/shells/xonsh/wrapper.nix
> @@ -0,0 +1,24 @@
> [...]
> +runCommand "${xonsh.pname}-${xonsh.version}"
> +{
> +  inherit (xonsh) pname version meta;
> +} ''
> +  mkdir -p $out/bin
> +  for bin in ${lib.getBin xonsh}/bin/*; do
> +    ln -s ${pythonEnv}/bin/$(basename "$bin") $out/bin/
> +  done

If you look a bit closer you can see that these are not the same.
What I do in this wrapper is to link a subset of binaries (those available in the xonsh package) from a python environment.
This is a filtering mechanism.
