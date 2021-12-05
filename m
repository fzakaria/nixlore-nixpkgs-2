From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: introduce several new options
Date: Sun, 05 Dec 2021 14:59:25 +0000
Message-ID: <147973.c986245474@nixpkgs.nixlore.dev>
In-Reply-To: <147973@nixpkgs.nixlore.dev>
References: <147973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147973#issuecomment-986245474
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks really cool! I could take a look that modules like Dokuwiki, Wordpress and Invoiceplane gets updated to support the new options of the Caddy module.
I guess it would still look like this:
```
  services.caddy = {
    enable = true;
    virtualHosts."example.com"  {
        extraConfig = ''
          root * /var/www
          file_server
          php_fastcgi unix/var/run/php-fpm/example.com.socket
        '';
```
