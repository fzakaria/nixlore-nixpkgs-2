From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-azure-login: init at 3.3.0
Date: Wed, 14 Apr 2021 17:24:28 +0000
Message-ID: <110634.rc613437792@nixpkgs.nixlore.dev>
In-Reply-To: <110634.patch.e6a047b14bff@nixpkgs.nixlore.dev>
References: <110634@nixpkgs.nixlore.dev> <110634.patch.e6a047b14bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110634#discussion_r613437792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -13,6 +13,19 @@ let
> [...]
> +      meta.platforms = pkgs.lib.platforms.linux;
> +      nativeBuildInputs = [ pkgs.makeWrapper ];
> +      prePatch = ''
> +        export PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=1
> +      '';
> +      postInstall = ''
> +        wrapProgram $out/bin/aws-azure-login \
> +            --set PUPPETEER_EXECUTABLE_PATH ${pkgs.chromium.outPath}/bin/chromium

```suggestion
            --set PUPPETEER_EXECUTABLE_PATH ${pkgs.chromium}/bin/chromium
```

It should auto find where the chromium binary is.
