From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 14 Dec 2022 16:13:04 +0000
Message-ID: <192285.rc1048672097@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1045150267@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1045150267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1048672097
X-GitHub-Login: illdefined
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

The confinement module should take care of that automatically, at least for executable dependencies.
