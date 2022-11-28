From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocm-related: 5.3.1 -> 5.3.3 & misc changes
Date: Mon, 28 Nov 2022 10:26:32 +0000
Message-ID: <202373.rc1033367567@nixpkgs.nixlore.dev>
In-Reply-To: <202373.rc1033005417@nixpkgs.nixlore.dev>
References: <202373@nixpkgs.nixlore.dev> <202373.rc1033005417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202373#discussion_r1033367567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clang-ocl/default.nix b/pkgs/development/libraries/clang-ocl/default.nix
> @@ -34,11 +35,18 @@ stdenv.mkDerivation rec {
>      "-DCMAKE_CXX_COMPILER=clang++"
>    ];
>  
> +  passthru.updateScript = writeScript "update.sh" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i bash -p curl jq common-updater-scripts
> +    rocmVersion="$(curl -sL "https://api.github.com/repos/RadeonOpenCompute/clang-ocl/releases?per_page=1" | jq '.[0].tag_name | split("-") | .[1]' --raw-output)"

I was more thinking about something like this https://github.com/NixOS/nixpkgs/blob/b0f8c96b9ef5998f3985c34c90cfd21f1ba8a1ce/pkgs/applications/emulators/citra/update.sh#L30 to make it truly optional
