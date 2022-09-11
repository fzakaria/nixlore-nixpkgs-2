From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Sun, 11 Sep 2022 15:39:30 +0000
Message-ID: <184511.rc967848245@nixpkgs.nixlore.dev>
In-Reply-To: <184511.rc962338053@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev> <184511.rc962338053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#discussion_r967848245
X-GitHub-Login: SuperSandro2000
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

We could extract it with something like which would be way better.

``jq -r '.browsers[] | select(.name == "chromium").revision' packages/playwright-core/browsers.json``
