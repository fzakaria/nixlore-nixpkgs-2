From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Sat, 13 May 2023 14:21:13 +0000
Message-ID: <207194.rc1192991508@nixpkgs.nixlore.dev>
In-Reply-To: <207194.patch.f341151cfa87@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.patch.f341151cfa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1192991508
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/pixelfed/default.nix b/pkgs/servers/web-apps/pixelfed/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      rm -R $out/bootstrap/cache
> +      # Move static contents for the NixOS module to pick it up, if needed.
> +      mv $out/bootstrap $out/bootstrap-static
> +      mv $out/storage $out/storage-static
> +      ln -s ${dataDir}/.env $out/.env
> +      ln -s ${dataDir}/storage $out/
> +      ln -s ${dataDir}/storage/app/public $out/public/storage
> +      ln -s ${runtimeDir} $out/bootstrap

This is a reasonable approach, though I recall that if you _really_ dig deep into `laravel` internals there is a way to avoid this. Probably not worth the effort, though...
