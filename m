From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/wordpress: Fix loosing theme and plugin settings on update
Date: Wed, 31 Aug 2022 23:13:48 +0000
Message-ID: <188863.c1233538927@nixpkgs.nixlore.dev>
In-Reply-To: <188863@nixpkgs.nixlore.dev>
References: <188863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188863#issuecomment-1233538927
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sample config
```nix
{
  security.acme.acceptTerms = true;
  security.acme.defaults.email = "x";
  services.httpd.adminAddr = "x";

  networking.firewall.allowedTCPPorts = [ 80 443 ];

  services.wordpress.sites = let wordpressPackages = pkgs.callPackage (builtins.fetchGit {
      url = "https://git.helsinki.tools/helsinki-systems/wp4nix";
      ref = "master";
    }) {}; in {
    "wordpress.x" = {
      plugins = [ wordpressPackages.plugins.woocommerce wordpressPackages.plugins.woocommerce-payments ];
      themes = [ wordpressPackages.themes.storefront ];
      package = pkgs.wordpress-core;
      database = {
        name = "wordpress";
      };
      virtualHost = {
        enableACME = true;
        forceSSL = true;
      };
    };
  };
}
```
