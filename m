From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lexend: init at 0.pre+date=2022-01-27
Date: Wed, 22 Jun 2022 12:44:33 +0000
Message-ID: <178231.rc903695919@nixpkgs.nixlore.dev>
In-Reply-To: <178231.patch.5b70697f7ba0@nixpkgs.nixlore.dev>
References: <178231@nixpkgs.nixlore.dev> <178231.patch.5b70697f7ba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178231#discussion_r903695919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/lexend/default.nix b/pkgs/data/fonts/lexend/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cd fonts
> +    for f in *; do
> +      mkdir -p $out/share/fonts/truetype/lexend/$f
> +      install $f/ttf/* $out/share/fonts/truetype/lexend/$f/
> +    done

If we only copy files we can also move this to postFetch in fetchFromGitHub.
