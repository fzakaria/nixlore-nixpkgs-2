From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Python: change bootstrapping.
Date: Mon, 28 Aug 2023 11:55:47 +0000
Message-ID: <248866.rc1307328553@nixpkgs.nixlore.dev>
In-Reply-To: <248866.rc1306706696@nixpkgs.nixlore.dev>
References: <248866@nixpkgs.nixlore.dev> <248866.rc1306706696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248866#discussion_r1307328553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scramp/default.nix b/pkgs/development/python-modules/scramp/default.nix
> @@ -40,6 +42,7 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      # Upstream uses versioningit to set the version
> +    sed -i "/versioningit >=/d" pyproject.toml
>      sed -i '/^name =.*/a version = "${version}"' pyproject.toml
>      sed -i "/dynamic =/d" pyproject.toml

I always find less code overhault more readable unless you are using some special character shortcuts. Like here, eg deduplicating pyproject.toml but as said it is not that super important and focusing on getting a setup-hook for verioningit is a better solution anyway.
