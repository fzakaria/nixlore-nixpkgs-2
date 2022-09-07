From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Wed, 07 Sep 2022 07:05:55 +0000
Message-ID: <184511.rc964461900@nixpkgs.nixlore.dev>
In-Reply-To: <184511.rc962337899@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev> <184511.rc962337899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#discussion_r964461900
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,223 @@
> [...]
> +      patchShebangs package/bin/*.sh
> +    '';
> +
> +    dontBuild = true;
> +
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      mv playwright.sh package $out/

Why? The drivers package is basically the extracted compiled drivers from upstream, patched to use Nix store paths for the Node interpreter.
