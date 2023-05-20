From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bitwarden: 2023.3.2 -> 2023.4.0; backport update to build against Node 18
Date: Sat, 20 May 2023 23:33:59 +0000
Message-ID: <230971.rc1199672560@nixpkgs.nixlore.dev>
In-Reply-To: <230971.rc1190868727@nixpkgs.nixlore.dev>
References: <230971@nixpkgs.nixlore.dev> <230971.rc1190868727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230971#discussion_r1199672560
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -22,23 +23,32 @@ let
> [...]
> -    inherit src version;
> -    sourceRoot = "source/apps/desktop/desktop_native";
> -    cargoSha256 = "sha256-XsAmVYWPPnY0cgBzpO2aWx/fh85fKr8kMO98cDMzOKk=";
> +    inherit src version patches;
> +    cargoSha256 = "sha256-VW9DmSh9jvqFCZjH1SAYkydSGjXSVEbv4CmtoJBiw5Y=";
>  
> -    patchFlags = [ "-p4" ];
> +    postPatch = ''

Yea my rationale is that we only need to *not* be in this dir for the patching, so get out of it ASAP after that. But doesn’t matter much to me.
