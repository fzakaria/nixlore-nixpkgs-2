From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sat, 10 Dec 2022 23:47:16 +0000
Message-ID: <192285.rc1045150267@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1045150267
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1031 @@
> [...]
> +            [ "${db.socket_dir}:${db.socket_dir}:norbind" ]
> +          ++ optionals (db ? socket)
> +            [ "${db.socket}:${db.socket}:norbind" ]
> +          ++ optionals (cfg.termsOfService != null)
> +            [ "${cfg.termsOfService}:${staticDir}/static/terms-of-service.html:norbind" ]
> +          ++ mapAttrsToList (key: val:
> +              "${val.package}:${staticDir}/frontends/${val.name}/${val.ref}:norbind")
> +            cfg.frontends;

It seems that everyone and their brother in nixpkgs adds `/nix/store` to BindReadOnlyPaths. I think _not_ doing so will be fragile, because Nix packages can always start referencing some other package's file by a symlink.
