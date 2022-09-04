From: "DGollings" <DGollings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Sun, 04 Sep 2022 19:11:17 +0000
Message-ID: <184511.rc962356981@nixpkgs.nixlore.dev>
In-Reply-To: <184511.rc962338053@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev> <184511.rc962338053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#discussion_r962356981
X-GitHub-Login: DGollings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,223 @@
> [...]
> +  in runCommand "playwright-browsers" {
> +    nativeBuildInputs = [ makeWrapper ];
> +  } ''
> +    mkdir -p $out/chromium-1005/chrome-linux $out/ffmpeg-1007
> +
> +    # See here for the Chrome options:
> +    # https://github.com/NixOS/nixpkgs/issues/136207#issuecomment-908637738
> +    makeWrapper ${chromium}/bin/chromium $out/chromium-1005/chrome-linux/chrome \

I'm very new to Nix, so I'm been playing with three different repos trying to get it all to work (in particular Firefox, Chromium works, thanks to the contributors here)

This file determines the version, would it be possible to 'grep' (parse) it in order to automatically extract the expected numbers?
It's simple to find,
`https://raw.githubusercontent.com/microsoft/playwright/v${playwright_version}/packages/playwright-core/browsers.json`
becomes
https://raw.githubusercontent.com/microsoft/playwright/v1.25.0/packages/playwright-core/browsers.json

And extracting Chromium (1019) or Firefox (1344) with even the associated/expected browser version should be easy enough for someone that knows what they are doing (?)

https://raw.githubusercontent.com/microsoft/playwright/v1.25.0/packages/playwright-core/browsers.json

In general, this repo is worth a view: https://github.com/voidus/nix-playwright-poc
