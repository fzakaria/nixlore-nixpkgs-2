From: "xPMo" <xPMo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [manual] Nextcloud alternate webserver reverse-proxy
Date: Thu, 13 Jul 2023 04:38:56 +0000
Message-ID: <243203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243203
X-GitHub-Login: xPMo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation for Nexcloud under "Using an alternative webserver as reverse-proxy (e.g. `httpd`)" [[source](https://github.com/NixOS/nixpkgs/blob/bb9685919e474fc9cf6873e0d48282be62c8d17c/nixos/modules/services/web-apps/nextcloud.md?plain=1#L130)] [[online](https://nixos.org/manual/nixos/stable/index.html#module-services-nextcloud-httpd)] is insufficient if extra apps are installed from the store or from nix.

I figured out a solution for Caddy, but I don't know Apache httpd well enough to contribute the needed config. I've included mine here as reference. The three lines I indicate need to be adapted to httpd for inclusion in the manual. The first one is trivial, the other two probably are too for someone who knows Apache.
```nix
  services.nginx.enable = false;
  services.phpfpm.pools.nextcloud.settings = {
    "listen.owner" = config.services.caddy.user;
    "listen.group" = config.services.caddy.group;
  };
  # Needed to read /var/lib/nextcloud
  users.groups.nextcloud.members = [ "nextcloud" config.services.caddy.user ];  # <<< this line

  # Caddy
  services.caddy = {
    enable = true;
    extraConfig = 
      ''
      example.tld {

        root * ${config.services.nextcloud.package}
        root /store-apps/* ${config.services.nextcloud.home}  # <<< these two lines
        root /nix-apps/* ${config.services.nextcloud.home}    # <<< these two lines
        encode zstd gzip

        php_fastcgi unix//${config.services.phpfpm.pools.nextcloud.socket}
        file_server

        header {
          Strict-Transport-Security max-age=31536000;
        }

        redir /.well-known/carddav /remote.php/dav 301
        redir /.well-known/caldav /remote.php/dav 301
      }
      '';
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243203
