From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin: init at unstable-2023-10-09
Date: Tue, 10 Oct 2023 21:23:04 +0000
Message-ID: <260292.rc1353440406@nixpkgs.nixlore.dev>
In-Reply-To: <260292.patch.1e0f348818e4@nixpkgs.nixlore.dev>
References: <260292@nixpkgs.nixlore.dev> <260292.patch.1e0f348818e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260292#discussion_r1353440406
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin/default.nix b/pkgs/data/themes/catppuccin/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +      # bottom
> +      mkdir -p $out/bottom
> +      cp ${builtins.getAttr "bottom" sources}/"themes/${variant}.toml" $out/bottom/
> +
> +    '' + lib.optionalString (lib.elem "k9s" themeList) ''
> +      # k9s
> +      mkdir -p $out/k9s
> +      cp ${builtins.getAttr "k9s" sources}/"dist/${variant}.yml" $out/k9s/

```suggestion
      cp "${sources.k9s}/dist/${variant}.yml" "$out/k9s/"
```
