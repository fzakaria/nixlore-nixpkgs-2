From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Submit/fix vega lite
Date: Wed, 29 Sep 2021 14:32:11 +0000
Message-ID: <139876.rc718581676@nixpkgs.nixlore.dev>
In-Reply-To: <139876.patch.7ce83b83ed82@nixpkgs.nixlore.dev>
References: <139876@nixpkgs.nixlore.dev> <139876.patch.7ce83b83ed82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139876#discussion_r718581676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -387,18 +387,21 @@ let
> [...]
> -          substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2pdf \
> -            --replace "npx -p vega vg2pdf"  "${self.vega-cli}/bin/vg2pdf"
> -          substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2svg \
> -            --replace "npx -p vega vg2svg"  "${self.vega-cli}/bin/vg2svg"
> -          substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2png \
> -            --replace "npx -p vega vg2png"  "${self.vega-cli}/bin/vg2png"
> +          cd node_modules
> +          vega_dependencies=`ls ${self.vega-cli}/lib/node_modules/vega-cli/node_modules`

```suggestion
          vega_dependencies=$(ls ${self.vega-cli}/lib/node_modules/vega-cli/node_modules)
```
