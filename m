From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bitwarden: 2023.3.2 -> 2023.4.0; backport update to build against Node 18
Date: Wed, 10 May 2023 12:28:08 +0000
Message-ID: <230971.rc1189836168@nixpkgs.nixlore.dev>
In-Reply-To: <230971.patch.7e50f350d309@nixpkgs.nixlore.dev>
References: <230971@nixpkgs.nixlore.dev> <230971.patch.7e50f350d309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230971#discussion_r1189836168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -22,23 +23,32 @@ let
> [...]
> -    cargoSha256 = "sha256-XsAmVYWPPnY0cgBzpO2aWx/fh85fKr8kMO98cDMzOKk=";
> +    inherit src version patches;
> +    cargoSha256 = "sha256-VW9DmSh9jvqFCZjH1SAYkydSGjXSVEbv4CmtoJBiw5Y=";
>  
> -    patchFlags = [ "-p4" ];
> +    postPatch = ''
> +      cd apps/desktop/desktop_native
> +    '';

Please use sourceRoot
