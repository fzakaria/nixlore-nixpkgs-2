From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Wed, 20 Apr 2022 10:38:26 +0000
Message-ID: <158486.rc853986912@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc853461998@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc853461998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r853986912
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/template.nix b/pkgs/applications/virtualization/singularity/template.nix
> @@ -0,0 +1,163 @@
> [...]
> +      if [ -f "$subPath" ]; then
> +        echo "Patching [Dd]efaultPath in \"$subPath\""
> +        sed -i 's|^\([ \t]*[Dd]efaultPath[ \t]*[:]\?=[ \t]*\)"[^"]*"|\1"${lib.makeBinPath propagatedBuildInputs}"|' "$subPath"
> +      fi
> +    done
> +
> +    # Try to make use of the existing configureFlags and configureFlagsArray
> +    # Code borrowed from pkgs/stdenv/generic/setup.sh configurePhase()

`buildGoModule` rewrites the `configurePhase` to do the module vendoring before the build starts.

This PR re-introduce the functionality of the default configurePhase by copying the related code from [`pkgs/stdenv/generic/setup.sh`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1006-L1061)
