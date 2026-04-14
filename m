From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Tue, 14 Apr 2026 18:23:23 +0000
Message-ID: <181866.rc3081567765@nixpkgs.nixlore.dev>
In-Reply-To: <181866.rc3080288051@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.rc3080288051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r3081567765
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xu/xu4/package.nix b/pkgs/by-name/xu/xu4/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    # need to report this upstream
> +    sed --in-place 's/-Wall/-Wall -Wno-error=format-security/g' src/Makefile
> +
> +    # disable git submodule init as part of build
> +    sed --in-place 's/^\s*git submodule.*//g' src/Makefile.common
> +
> +    # set binary version (ref https://github.com/NixOS/nixpkgs/commit/571e02812f5da12fd851557ebbacea72fc7b5121#r129407907 )
> +    sed --in-place 's/DR-1.0/${version}/' src/Makefile.common

applied in https://github.com/NixOS/nixpkgs/pull/181866/changes/eab8635bae56ad99266a5373bee63a96b93a4bf5
