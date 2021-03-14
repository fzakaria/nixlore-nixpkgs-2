From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] pythonPackages.*: switch many packages to disabledTestPaths
Date: Sun, 14 Mar 2021 16:40:51 +0000
Message-ID: <115365.rc593927823@nixpkgs.nixlore.dev>
In-Reply-To: <115365.patch.4a3cc9ba097d@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev> <115365.patch.4a3cc9ba097d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365#discussion_r593927823
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
> @@ -26,23 +26,28 @@ buildPythonApplication rec {
> [...]
> -    sed -i 's/^requests.*$/requests>=2.2/' requirements.txt
> -    sed -i "s/'request.*'/'requests >= 2.2'/" setup.py
> +  # postPatch = ''
> +  #   sed -i 's/^requests.*$/requests>=2.2/' requirements.txt
> +  #   sed -i "s/'request.*'/'requests >= 2.2'/" setup.py
> +  # '';
> +
> +  # network tests fails on darwin

They fail to import?
