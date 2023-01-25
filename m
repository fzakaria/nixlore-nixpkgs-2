From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime-music: remove python-Levenshtein
Date: Wed, 25 Jan 2023 22:11:40 +0000
Message-ID: <212425.rc1087238329@nixpkgs.nixlore.dev>
In-Reply-To: <212425.rc1087237931@nixpkgs.nixlore.dev>
References: <212425@nixpkgs.nixlore.dev> <212425.rc1087237931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212425#discussion_r1087238329
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
> @@ -38,12 +40,21 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> +  postPatch = ''
> +    sed -i "/--cov/d" setup.cfg
> +    sed -i "/--no-cov-on-fail/d" setup.cfg
> +    # https://github.com/sublime-music/sublime-music/pull/370
> +    # Can be removed in later versions (probably > 0.11.16)
> +    substituteInPlace pyproject.toml \
> +      --replace 'python-Levenshtein = "^0.12.0"' 'Levenshtein = ">0.12.0"'

Also the project has migrated to GitHub.
