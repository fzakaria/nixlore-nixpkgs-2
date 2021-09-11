From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2021.Q3.4 -> 2021.Q3.6
Date: Sat, 11 Sep 2021 19:26:22 +0000
Message-ID: <135526.rc706659880@nixpkgs.nixlore.dev>
In-Reply-To: <135526.patch.b45c5e203c01@nixpkgs.nixlore.dev>
References: <135526@nixpkgs.nixlore.dev> <135526.patch.b45c5e203c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135526#discussion_r706659880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
> @@ -79,6 +80,22 @@ in stdenv.mkDerivation rec {
>    # Keep the rpath, otherwise vulkaninfo and vkcube segfault
>    dontPatchELF = true;
>  
> +  passthru.updateScript = writeScript "update.sh" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i bash -p curl jq common-updater-scripts

missing: gnused and maybe coreutils.
