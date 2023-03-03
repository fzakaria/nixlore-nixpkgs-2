From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSUserEnv: add version arg
Date: Fri, 03 Mar 2023 00:04:50 +0000
Message-ID: <219091.rc1123889894@nixpkgs.nixlore.dev>
In-Reply-To: <219091.rc1123039506@nixpkgs.nixlore.dev>
References: <219091@nixpkgs.nixlore.dev> <219091.rc1123039506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219091#discussion_r1123889894
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
> @@ -192,7 +194,11 @@ let
>  
>    bin = writeShellScriptBin name (bwrapCmd { initArgs = ''"$@"''; });
>  
> -in runCommandLocal name {
> +  versionStr = lib.optionalString (! isNull version) ("-" + version);

Good call, much nicer.
