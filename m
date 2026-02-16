From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxgw-{wenkai{,-tc,-screen},neoxihei}: remove to be replaced by lxgw-fonts
Date: Mon, 16 Feb 2026 02:06:15 +0000
Message-ID: <471872.rc2810376711@nixpkgs.nixlore.dev>
In-Reply-To: <471872.patch.8e8f950a9d13@nixpkgs.nixlore.dev>
References: <471872@nixpkgs.nixlore.dev> <471872.patch.8e8f950a9d13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471872#discussion_r2810376711
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260216020615.XwPd5PNinL8j5LnsDB9xCjt29XJ0MWyus2TX6O_MZPE@z>

> diff --git a/pkgs/data/fonts/lxgw-fonts/default.nix b/pkgs/data/fonts/lxgw-fonts/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +              runHook ppostInstall
> +            ''
> +          else
> +            ''
> +              runHook preInstall
> +              find . -name '*.ttf' -exec install -Dt $out/share/fonts/truetype/${fontName} {} \;
> +              runHook postInstall
> +            '';

Not sure if `ttf` is a good name as both seems to install ttf files.
Also, consider extracting the two `runHook` parts.
