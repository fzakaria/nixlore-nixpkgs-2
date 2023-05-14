From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Sun, 14 May 2023 15:09:07 +0000
Message-ID: <207194.rc1193163773@nixpkgs.nixlore.dev>
In-Reply-To: <207194.rc1192991508@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.rc1192991508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1193163773
X-GitHub-Login: RaitoBezarius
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

Yeah, I would love to clean it up later though! :)
