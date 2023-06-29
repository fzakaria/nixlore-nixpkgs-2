From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry2nix: 1.41.0 -> 1.42.0
Date: Thu, 29 Jun 2023 13:51:14 +0000
Message-ID: <240439.rc1246652062@nixpkgs.nixlore.dev>
In-Reply-To: <240439.patch.5253398b78bd@nixpkgs.nixlore.dev>
References: <240439@nixpkgs.nixlore.dev> <240439.patch.5253398b78bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240439#discussion_r1246652062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/default.nix
> @@ -17,7 +17,7 @@ let
>    toPluginAble = (import ./plugins.nix { inherit pkgs lib; }).toPluginAble;
>  
>    # List of known build systems that are passed through from nixpkgs unmodified
> -  knownBuildSystems = lib.importJSON ./known-build-systems.json;
> +  knownBuildSystems = builtins.fromJSON (builtins.readFile ./known-build-systems.json);

Can you please upstream this? Thanks
