From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TandoorRecipes: failing to save images (to sql database)
Date: Sat, 08 Feb 2025 10:11:53 +0000
Message-ID: <200219.c2644811303@nixpkgs.nixlore.dev>
In-Reply-To: <200219@nixpkgs.nixlore.dev>
References: <200219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200219#issuecomment-2644811303
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks I just retried with `GUNICORN_MEDIA=0` and with this nginx config
```
    services.nginx.virtualHosts."tandoor.MYDOMAIN.TLD" = {
      ...
      locations = {
        "/media" = {
          root = "${dataDir}"; # dir that contains the "media" directory, e.g., /var/lib/tandoor-recipes
          extraConfig = ''
            add_header Content-Disposition 'attachment; filename="$args"';
          '';
        };
        "/" = {
          proxyPass = "http://127.0.0.1:${toString internalPort}";
          priority = 500;
          extraConfig = ''
            proxy_set_header Upgrade $http_upgrade;
            proxy_set_header Connection "upgrade";
          '';
        };
      };
      extraConfig = ''
        client_max_body_size 54M;
      '';
    };
```
and it works (note however that uploads seem to be much slower compared to the docker container which I do not understand why).
