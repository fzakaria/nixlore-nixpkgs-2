From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: save as root fixed
Date: Thu, 16 Sep 2021 21:14:17 +0000
Message-ID: <137912.rc710491667@nixpkgs.nixlore.dev>
In-Reply-To: <137912.rc710373191@nixpkgs.nixlore.dev>
References: <137912@nixpkgs.nixlore.dev> <137912.rc710373191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137912#discussion_r710491667
X-GitHub-Login: pshirshov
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

I have no idea how to/what is it but you are very welcome to propose a change. I would be happy to learn something new about nix.
