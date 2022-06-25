From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: init at 6.22
Date: Sat, 25 Jun 2022 00:17:16 +0000
Message-ID: <178893.rc906607091@nixpkgs.nixlore.dev>
In-Reply-To: <178893.patch.59990a614f9a@nixpkgs.nixlore.dev>
References: <178893@nixpkgs.nixlore.dev> <178893.patch.59990a614f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178893#discussion_r906607091
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gam/default.nix b/pkgs/tools/admin/gam/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp gam.py $out/bin/gam
> +    mkdir -p $out/lib/${python3.libPrefix}/site-packages
> +    cp -r gam $out/lib/${python3.libPrefix}/site-packages
> +  '';
> +
> +  checkPhase = ''

Please add pre/post `runHook`s.
