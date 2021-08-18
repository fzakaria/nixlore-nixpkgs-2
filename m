From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: add config option for multiple configurations
Date: Wed, 18 Aug 2021 01:07:07 +0000
Message-ID: <134384.c900736262@nixpkgs.nixlore.dev>
In-Reply-To: <134384@nixpkgs.nixlore.dev>
References: <134384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134384#issuecomment-900736262
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't used `caddy` so maybe a bad idea... but I remodeled the `httpd` module `virtualHosts` options after those in [nginx](https://search.nixos.org/options?channel=21.05&from=0&size=50&sort=relevance&query=services.nginx.virtualHosts). If you thought it was a good idea and were interested in doing so I would be happy to lend a hand. It would give me an excuse to learn `caddy`. Using your example above I could imagine something along these lines:
```nix
services.caddy.enable = true;
services.caddy.virtualHosts."union.rocks" = {
  serverAliases = [ "www.union.rocks" ];
  locations."/".proxyPass = "127.0.0.1:${toString config.services.union.instances.green.port}";
  locations."/uploads" = {
    alias = "/var/lib/union";
  };
  extraConfig = ''
    import ban_bot
    import static_assets
    encode zstd gzip
  '';
};
```

Again... I don't know `caddy`, so take the above as a rough sketch.
