From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Mon, 17 Jul 2023 16:57:46 +0000
Message-ID: <242681.rc1265650981@nixpkgs.nixlore.dev>
In-Reply-To: <242681.patch.df21f9e39c90@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.patch.df21f9e39c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1265650981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    mkdir lib/gi-crystal
> +    cp -r ${gi-crystal}/* lib/gi-crystal
> +
> +    chmod +w lib/gi-crystal/src/auto
> +    ${gi-crystal}/bin/gi-crystal -o lib/gi-crystal/src/auto

That should be added to nativeBuildInputs instead
