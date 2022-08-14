From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Sun, 14 Aug 2022 20:03:44 +0000
Message-ID: <186697.rc945336252@nixpkgs.nixlore.dev>
In-Reply-To: <186697.patch.e7a66a4a2200@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.patch.e7a66a4a2200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r945336252
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      rm src/quarto-${finalAttrs.version}/bin/tools/esbuild
> +
> +      mv src/quarto-${finalAttrs.version}/bin/* $out/bin
> +      mv src/quarto-${finalAttrs.version}/share/* $out/share
> +
> +      ln -s ${deno.outPath}/bin/deno $out/bin/tools/deno
> +      ln -s ${pandoc.outPath}/bin/pandoc $out/bin/tools/pandoc
> +      ln -s ${esbuild.outPath}/bin/esbuild $out/bin/tools/esbuild

```suggestion
      ln -s ${deno}/bin/deno $out/bin/tools/deno
      ln -s ${pandoc}/bin/pandoc $out/bin/tools/pandoc
      ln -s ${esbuild}/bin/esbuild $out/bin/tools/esbuild
```
