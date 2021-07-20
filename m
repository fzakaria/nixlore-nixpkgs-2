From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fast-cli: 1.0.0 -> 3.0.1
Date: Tue, 20 Jul 2021 07:41:25 +0000
Message-ID: <130698.rc672883628@nixpkgs.nixlore.dev>
In-Reply-To: <130698.patch.d9ef8c9b8d92@nixpkgs.nixlore.dev>
References: <130698@nixpkgs.nixlore.dev> <130698.patch.d9ef8c9b8d92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130698#discussion_r672883628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -35,6 +35,18 @@ let
> [...]
> +        prePatch = ''
> +          export PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=1
> +        '';
> +        postInstall = ''
> +          wrapProgram $out/bin/fast \
> +            --set PUPPETEER_EXECUTABLE_PATH ${pkgs.chromium.outPath}/bin/chromium
> +        '';
> +      });

```suggestion
    fast-cli = super.fast-cli.override ({
      nativeBuildInputs = [ pkgs.makeWrapper ];
      prePatch = ''
        export PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=1
      '';
      postInstall = ''
        wrapProgram $out/bin/fast \
          --set PUPPETEER_EXECUTABLE_PATH ${pkgs.chromium.outPath}/bin/chromium
      '';
    });
```
