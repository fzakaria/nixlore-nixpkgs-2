From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Flutter fixup
Date: Wed, 23 Feb 2022 14:15:40 +0000
Message-ID: <160942.rc812934740@nixpkgs.nixlore.dev>
In-Reply-To: <160942.rc810654035@nixpkgs.nixlore.dev>
References: <160942@nixpkgs.nixlore.dev> <160942.rc810654035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160942#discussion_r812934740
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
> @@ -223,20 +227,25 @@ let
> [...]
>      flutter build linux --release -v
> +  '';
>  
> +  buildPhase = ''
> +    runHook preBuild
> +    runHook flutterBuildPhase
>      runHook postBuild
>    '';

Hrm I'll leave the phases as-is for now. It was initially added to package appflowy, but that is already packaged as bin derivation.
