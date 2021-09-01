From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Wed, 01 Sep 2021 08:28:19 +0000
Message-ID: <136101.rc699996521@nixpkgs.nixlore.dev>
In-Reply-To: <136101.patch.0b2d9625c20c@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev> <136101.patch.0b2d9625c20c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#discussion_r699996521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/oni2/common.nix b/pkgs/applications/editors/oni2/common.nix
> @@ -0,0 +1,265 @@
> [...]
> +    set BASH $(which bash)
> +    echo "#!$BASH" > wrapped-bash/bash
> +    export | sed 's/PATH="/PATH="$PATH:/' >> wrapped-bash/bash
> +    echo "exec $BASH \"\$@\"" >> wrapped-bash/bash
> +    chmod +x wrapped-bash/bash
> +
> +    # Use custom builder for Oni2 to provide necessary environment to it
> +    echo 'declare -x NIX_LDFLAGS="$NIX_LDFLAGS -lXext -lharfbuzz -ljpeg -lpthread -lpng -lexpat"' > build.sh

Can we set the variable globally?
