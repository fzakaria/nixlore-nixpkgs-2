From: "basile-henry" <basile-henry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Reproducible setuptools
Date: Tue, 17 Nov 2020 08:33:53 +0000
Message-ID: <104009.rc524970700@nixpkgs.nixlore.dev>
In-Reply-To: <104009.rc524959614@nixpkgs.nixlore.dev>
References: <104009@nixpkgs.nixlore.dev> <104009.rc524959614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104009#discussion_r524970700
X-GitHub-Login: basile-henry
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

Sure I can do that :+1:
