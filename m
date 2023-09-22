From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] python3Packages.flitBuildHook: remove
Date: Fri, 22 Sep 2023 14:30:49 +0000
Message-ID: <254309.rc1334462277@nixpkgs.nixlore.dev>
In-Reply-To: <254309.rc1330104502@nixpkgs.nixlore.dev>
References: <254309@nixpkgs.nixlore.dev> <254309.rc1330104502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254309#discussion_r1334462277
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zeversolarlocal/default.nix b/pkgs/development/python-modules/zeversolarlocal/default.nix
> @@ -21,6 +22,19 @@ buildPythonPackage rec {
>      sha256 = "ExZy5k5RE7k+D0lGmuIkGWrWQ+m24K2oqbUEg4BAVuY=";
>    };
>  
> +  # patch below won't apply due to different line endings
> +  prePatch = ''

This needs to run before `patchPhase` where `patches` are applied
