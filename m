From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Flutter fixup
Date: Sun, 20 Feb 2022 16:52:26 +0000
Message-ID: <160942.rc810654162@nixpkgs.nixlore.dev>
In-Reply-To: <160942.rc810654037@nixpkgs.nixlore.dev>
References: <160942@nixpkgs.nixlore.dev> <160942.rc810654037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160942#discussion_r810654162
X-GitHub-Login: mkg20001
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

The user might want to overwrite configurePhase and then it would be skipped. Also using preConfigurePhases not sure if this will work.
