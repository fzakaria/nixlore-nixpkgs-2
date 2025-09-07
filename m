From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.installApplication + unpkg + unxar: init
Date: Sun, 07 Sep 2025 11:16:49 +0000
Message-ID: <147567.rc2328637852@nixpkgs.nixlore.dev>
In-Reply-To: <147567.patch.0a8c91ef3b4d@nixpkgs.nixlore.dev>
References: <147567@nixpkgs.nixlore.dev> <147567.patch.0a8c91ef3b4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147567#discussion_r2328637852
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/installApplication/default.nix b/pkgs/os-specific/darwin/installApplication/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  phases = [ "unpackPhase" "installPhase" ];
> +
> +  installPhase = ''
> +      # .dmg files or compressed Applications
> +      app=( ./*.app )
> +      if [ ! -z "$app" ]; then
> +        mkdir -p $out/Applications
> +        mv -n "$app" $out/Applications/

If I read this bash correctly, then `app=( ./*.app )` creates an array of all application bundles, while `mv -n "$app" $out/Applications/` will move just the first one over to `$out/Applications`
