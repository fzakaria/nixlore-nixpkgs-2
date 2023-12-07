From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Thu, 07 Dec 2023 18:38:05 +0000
Message-ID: <256324.rc1419453132@nixpkgs.nixlore.dev>
In-Reply-To: <256324.rc1418048382@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev> <256324.rc1418048382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#discussion_r1419453132
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -0,0 +1,249 @@
> [...]
> +    postPatchelf =
> +      let
> +        # Note the double dollar sign -- we want to interpolate the variable in bash, not the string.
> +        mkJoinWithOutOutputCommand = output: ''${meta.getExe lndir} "${"$" + output}" "$out"'';
> +      in
> +      ''
> +        mkdir -p "$out"
> +        ${strings.concatMapStringsSep "\n" mkJoinWithOutOutputCommand (builtins.tail finalAttrs.outputs)}

Resolved in c4a4f59fe7c56e97c69d1e852d9e5fe1dcca3dda
