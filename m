From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Reproducible setuptools
Date: Tue, 17 Nov 2020 08:14:47 +0000
Message-ID: <104009.rc524959614@nixpkgs.nixlore.dev>
In-Reply-To: <104009.patch.ec0483b2b910@nixpkgs.nixlore.dev>
References: <104009@nixpkgs.nixlore.dev> <104009.patch.ec0483b2b910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104009#discussion_r524959614
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
> @@ -27,14 +27,22 @@ let
> [...]
>      '';
>  
> +    # Here we untar the sdist and retar it in order to control the timestamps
> +    # of all the files included
>      installPhase = ''
> -      echo "Moving sdist..."
> -      mv dist/*.tar.gz $out
> +      echo "Repackaging sdist..."

please do the repackaging in the `buildPhase`, and keep the `mv` in `installPhase`. It's good practice to keep the two steps in distinct phases.
