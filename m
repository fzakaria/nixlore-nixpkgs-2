From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add proxyCache options
Date: Sun, 06 Nov 2022 18:14:14 +0000
Message-ID: <198314.c1304861381@nixpkgs.nixlore.dev>
In-Reply-To: <198314@nixpkgs.nixlore.dev>
References: <198314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198314#issuecomment-1304861381
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we configure only one `proxy_cache_path` ?

Are you talking about this variant?:
```
  proxy_cache_path /var/cache/nginx keys_zone=${cfg.extraOptions}
```

Advanced settings are needed so that can flexibly configure caching for a virtual host:
```
        locations."@proxy" = {
...
          extraConfig = ''
            ${nginxProxyHeaders}
            proxy_pass_header Server;
            proxy_buffering on;
            proxy_redirect off;
            proxy_cache ${config.services.nginx.proxyCache.keysZoneName};
            proxy_cache_valid 200 7d;
            proxy_cache_valid 410 24h;
...
```
