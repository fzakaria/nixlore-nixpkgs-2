From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: caddy support
Date: Fri, 20 Aug 2021 03:27:56 +0000
Message-ID: <132663.c902402641@nixpkgs.nixlore.dev>
In-Reply-To: <132663@nixpkgs.nixlore.dev>
References: <132663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132663#issuecomment-902402641
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That PR has just been merged. There is now a virtualHosts option in caddy that works in the following way
```
caddy.virtualHosts."http://hostname" = {
   serverAliases = [ "www.hostname" ]; (optional)
   extraConfig = ''
          root    * /${pkg hostName cfg}/share/wordpress
          file_server
          php_fastcgi unix/${config.services.phpfpm.pools."wordpress-${hostName}".socket}
          @uploads {
            path_regexp path /uploads\/(.*)\.php
          }
          rewrite @uploads /
          @wp-admin {
            path  not ^\/wp-admin/*
          }
          rewrite @wp-admin {path}/index.php?{query}
   ''
};
```

basically at the moment everything is dumped into extraConfig. I'm open to feedback on what to options to extract from caddy users.
If you don't mind rebasing, I can help you get this merged.
(the one advantage of having the virtualhosts is that now caddy config is merged and not overridden, so caddy users can use caddy to expose other things).
