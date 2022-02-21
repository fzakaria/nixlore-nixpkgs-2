From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Flutter fixup
Date: Mon, 21 Feb 2022 02:47:33 +0000
Message-ID: <160942.rc810742849@nixpkgs.nixlore.dev>
In-Reply-To: <160942.rc810654037@nixpkgs.nixlore.dev>
References: <160942@nixpkgs.nixlore.dev> <160942.rc810654037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160942#discussion_r810742849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
> @@ -223,20 +227,25 @@ let
> [...]
>    '';
>  
> -  buildPhase = ''
> -    runHook preBuild
> +  preConfigurePhases = [ "flutterConfigurePhase" ];
>  
> +  # avoid cmake phase
> +  configurePhase = "true";

What happens if we just leave configurePhase and don't do anything to it? Maybe we just want to disable cmake and ninja?
