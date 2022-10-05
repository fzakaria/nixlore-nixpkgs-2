From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortune-mod: create fortuneExtensions
Date: Wed, 05 Oct 2022 20:33:25 +0000
Message-ID: <194516.rc988329222@nixpkgs.nixlore.dev>
In-Reply-To: <194516.patch.2cee8a2a324d@nixpkgs.nixlore.dev>
References: <194516@nixpkgs.nixlore.dev> <194516.patch.2cee8a2a324d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194516#discussion_r988329222
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
> @@ -1,4 +1,29 @@
> [...]
> +      postBuild = ''
> +      files=$(find $out/share/fortunes -type f -exec readlink -f {} \;)
> +
> +      for i in $files; do
> +        if ! [ "$(readlink -f "$out/share/fortunes/$(basename $i)")" = "$i" ]; then
> +          ln -sf $i $out/share/fortunes/$(basename $i)
> +        fi
> +      done

```suggestion
        files=$(find $out/share/fortunes -type f -exec readlink -f {} \;)

        for i in $files; do
          name="$(basename $i)"
          if ! [ "$(readlink -f "$out/share/fortunes/$name")" = "$i" ]; then
            ln -sf "$i" "$out/share/fortunes/$name"
          fi
        done
```
