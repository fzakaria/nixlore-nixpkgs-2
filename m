From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/keycloak: Init
Date: Wed, 07 Oct 2020 17:42:14 +0000
Message-ID: <99906.rc501195393@nixpkgs.nixlore.dev>
In-Reply-To: <99906.rc500939834@nixpkgs.nixlore.dev>
References: <99906@nixpkgs.nixlore.dev> <99906.rc500939834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99906#discussion_r501195393
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -0,0 +1,441 @@
> [...]
> +                  popd
> +              fi
> +              '' + ''
> +              chown -R keycloak:keycloak /var/lib/keycloak/
> +              chmod -R u+rwX,g-rwx,o-rwx /var/lib/keycloak/
> +              ${pkgs.acl}/bin/setfacl -R -m d:u:keycloak:rwX /var/lib/keycloak/
> +              ${pkgs.acl}/bin/setfacl -R -m d:g::-,d:o::- /var/lib/keycloak/
> +              chown keycloak:keycloak /run/wrappers/bin/keycloak

Well, it was a quick and dirty way to assign the correct permissions for current and future files and the wrapper was needed when I, for some reason, decided to use `CapabilityBoundingSet` instead of `AmbientCapabilities`. All of it is removed now :)
