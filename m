From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimp: fix build on aarch64-darwin
Date: Tue, 04 Oct 2022 11:30:38 +0000
Message-ID: <193680.rc986751716@nixpkgs.nixlore.dev>
In-Reply-To: <193680.patch.4ef739adf115@nixpkgs.nixlore.dev>
References: <193680@nixpkgs.nixlore.dev> <193680.patch.4ef739adf115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193680#discussion_r986751716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
> @@ -19,15 +19,7 @@ python27Packages.buildPythonApplication {
> [...]
> -    */
> -    (python27Packages.configargparse.overridePythonAttrs (old: {
> -      doCheck = stdenv.hostPlatform.system != "aarch64-darwin";
> -    }))
> +    python27Packages.configargparse
>    ];
>  
>    patchPhase = ''

This should be postPatch
