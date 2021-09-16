From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: save as root fixed
Date: Thu, 16 Sep 2021 18:29:23 +0000
Message-ID: <137912.rc710373191@nixpkgs.nixlore.dev>
In-Reply-To: <137912.patch.ecf4ca4c2363@nixpkgs.nixlore.dev>
References: <137912@nixpkgs.nixlore.dev> <137912.patch.ecf4ca4c2363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137912#discussion_r710373191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -108,6 +111,18 @@ let
> [...]
>      '';
>  
> +    # See https://github.com/NixOS/nixpkgs/issues/49643#issuecomment-873853897
> +    postPatch = ''
> +      # this is a fix for "save as root" functionality
> +      packed="resources/app/node_modules.asar"
> +      unpacked="resources/app/node_modules"
> +      ${nodePackages.asar}/bin/asar extract "$packed" "$unpacked"

Why not use nativeBuildInputs?
