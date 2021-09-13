From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2021.Q3.4 -> 2021.Q3.6
Date: Mon, 13 Sep 2021 09:19:33 +0000
Message-ID: <135526.rc707154313@nixpkgs.nixlore.dev>
In-Reply-To: <135526.rc706659880@nixpkgs.nixlore.dev>
References: <135526@nixpkgs.nixlore.dev> <135526.rc706659880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135526#discussion_r707154313
X-GitHub-Login: Flakebi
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

Thanks, fixed
