From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init 1.3.0
Date: Sun, 24 Sep 2023 20:02:51 +0000
Message-ID: <257063.rc1335238119@nixpkgs.nixlore.dev>
In-Reply-To: <257063.patch.266e0f99a483@nixpkgs.nixlore.dev>
References: <257063@nixpkgs.nixlore.dev> <257063.patch.266e0f99a483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257063#discussion_r1335238119
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    cp init.lua $LUNARVIM_BASE_DIR
> +    cp -r {lua,snapshots} $LUNARVIM_BASE_DIR
> +
> +    # Create laucher script
> +
> +    ## Copy template to where the installer script expects it
> +    mkdir -p $LUNARVIM_BASE_DIR/utils/bin/
> +    cp ./utils/bin/lvim.template $LUNARVIM_BASE_DIR/utils/bin/lvim.template

```suggestion
    install -D ./utils/bin/lvim.template -t $LUNARVIM_BASE_DIR/utils/bin
```
