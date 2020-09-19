From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add nodePackages vega-cli and vega-lite
Date: Sat, 19 Sep 2020 14:34:43 +0000
Message-ID: <97908.rc491457458@nixpkgs.nixlore.dev>
In-Reply-To: <97908.patch.9c12892e7ba1@nixpkgs.nixlore.dev>
References: <97908@nixpkgs.nixlore.dev> <97908.patch.9c12892e7ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97908#discussion_r491457458
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -181,6 +181,21 @@ let
> [...]
> +        postInstall = ''
> +        substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2pdf \
> +          --replace "npx -p vega vg2pdf"  "${self.vega-cli}/bin/vg2pdf"
> +        substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2svg \
> +          --replace "npx -p vega vg2svg"  "${self.vega-cli}/bin/vg2svg"
> +        substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2png \
> +          --replace "npx -p vega vg2png"  "${self.vega-cli}/bin/vg2png"
> +    '';

```suggestion
          substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2pdf \
            --replace "npx -p vega vg2pdf"  "${self.vega-cli}/bin/vg2pdf"
          substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2svg \
            --replace "npx -p vega vg2svg"  "${self.vega-cli}/bin/vg2svg"
          substituteInPlace $out/lib/node_modules/vega-lite/bin/vl2png \
            --replace "npx -p vega vg2png"  "${self.vega-cli}/bin/vg2png"
      '';
```

Sorry for the nitpick, but it should be perfect now!
