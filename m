From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Wed, 17 Feb 2021 19:52:49 +0000
Message-ID: <112322.c780810817@nixpkgs.nixlore.dev>
In-Reply-To: <112322@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#issuecomment-780810817
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My usage idea for interested people (Yeah I know I should probably use DNSSEC instead of hijacking my own website's dns for services that are only available in my home; also the secret handling is not meant seriously):
NixOS config excerpt
```nix
{
  security.acme.server = "https://localhost:8443/acme/acme/directory";
  security.acme.email = "root@example.org";
  security.acme.acceptTerms = true;

  environment.etc."nixos/secrets/pi-smallstep-ca".source = ../secrets/pi-smallstep-ca; # needed because it's a VM
  services.step-ca = {
    enable = true;
    address = "127.0.0.1";
    port = 8443;
    intermediatePasswordFile = "/etc/nixos/secrets/pi-smallstep-ca";
    settings = {
      dnsNames = ["localhost"];
      root = ../secrets/root-ca.crt;
      crt = ../secrets/intermediate_ca.crt;
      key = ../secrets/intermediate_ca.key;
      db = {
        type = "badger";
        dataSource = "/var/lib/step-ca/db";
      };
      authority = {
        provisioners = [
          {
            type = "ACME";
            name = "acme";
          }
        ];
      };
    };
  };
  security.pki.certificateFiles = [ ../secrets/root-ca.crt ../secrets/intermediate_ca.crt ];

  services.httpd.adminAddr = "root@example.org";

  # https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/bind.nix
  # networking.resolvconf.useLocalResolver = false; # to unbreak your internet
  services.bind = {
    enable = true;
    zones = [
      {
        name = "rpz";
        master = true;
        file = pkgs.writeText "bind.conf"
        ''
$TTL    604800
@                    IN      SOA     localhost. root.localhost. (
                              5         ; Serial
                         604800         ; Refresh
                          86400         ; Retry
                        2419200         ; Expire
                         604800 )       ; Negative Cache TTL
                             IN      NS localhost.

blog.example.org  A       127.0.0.1
        '';
      }
    ];
    extraOptions = ''
      response-policy { zone "rpz"; };
    '';
  };

  # https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/wordpress.nix
  services.wordpress."blog.example.org" = {
    virtualHost = {
      forceSSL = true;
      enableACME = true;
    };
  };

  services.mysql.package = pkgs.mariadb;
}

```
![image](https://user-images.githubusercontent.com/13287984/108259687-b0635b80-7161-11eb-8969-1ecc5cebafe4.png)
