From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] python3Packages.flitBuildHook: remove
Date: Tue, 19 Sep 2023 13:12:48 +0000
Message-ID: <254309.rc1330104726@nixpkgs.nixlore.dev>
In-Reply-To: <254309.patch.4fcabcd8371c@nixpkgs.nixlore.dev>
References: <254309@nixpkgs.nixlore.dev> <254309.patch.4fcabcd8371c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254309#discussion_r1330104726
X-GitHub-Login: SuperSandro2000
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
> +    sed -e "s/\r//g" -i pyproject.toml

Why not use dos2unix?
