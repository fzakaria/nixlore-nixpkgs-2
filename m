From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init 1.3.0
Date: Sun, 24 Sep 2023 20:10:22 +0000
Message-ID: <257063.rc1335239003@nixpkgs.nixlore.dev>
In-Reply-To: <257063.patch.266e0f99a483@nixpkgs.nixlore.dev>
References: <257063@nixpkgs.nixlore.dev> <257063.patch.266e0f99a483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257063#discussion_r1335239003
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    export XDG_DATA_HOME='"$HOME/.local/share"'
> +    export XDG_CACHE_HOME='"$HOME/.cache"'
> +    export XDG_CONFIG_HOME='"$HOME/.config"'
> +
> +    bash ./utils/installer/install_bin.sh
> +    mv $out/bin/lvim $out/bin/.lvim-wrapped
> +    makeWrapper "$out/bin/.lvim-wrapped" "$out/bin/lvim" \
> +      --prefix PATH : ${lib.makeBinPath runtimeDeps }

```suggestion
    wrapProgram "$out/bin/lvim" \
      --prefix PATH : ${lib.makeBinPath runtimeDeps }
```
