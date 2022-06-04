From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sticky: init at 1.8
Date: Sat, 04 Jun 2022 13:17:05 +0000
Message-ID: <174119.rc889530014@nixpkgs.nixlore.dev>
In-Reply-To: <174119.patch.2b71239bb273@nixpkgs.nixlore.dev>
References: <174119@nixpkgs.nixlore.dev> <174119.patch.2b71239bb273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174119#discussion_r889530014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sticky/default.nix b/pkgs/applications/misc/sticky/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mv usr/lib $out
> +    mv usr/share $out
> +    patchShebangs $out/lib/sticky
> +    sed -i -e "s|/usr/share|$out/share|" $out/lib/sticky/*.py

Can we do this in postPatch already?
