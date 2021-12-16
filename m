From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] figma: init at 0.8.1
Date: Thu, 16 Dec 2021 12:56:07 +0000
Message-ID: <136387.rc770514294@nixpkgs.nixlore.dev>
In-Reply-To: <136387.patch.2e3b206f123c@nixpkgs.nixlore.dev>
References: <136387@nixpkgs.nixlore.dev> <136387.patch.2e3b206f123c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136387#discussion_r770514294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/figma/default.nix b/pkgs/applications/graphics/figma/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +      # Link binary
> +      mkdir -p $out/bin
> +      ln -s $out/etc/figma-linux/figma-linux $out/bin/figma
> +
> +      # Link desktop item
> +      mkdir -p $out/share/applications
> +      ln -s ${desktopItem}/share/applications/* $out/share/applications

Please use copyDesktopItems instead. This requires adding hooks to installPhase.
