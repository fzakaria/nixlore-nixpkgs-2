From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Thu, 06 May 2021 06:55:35 +0000
Message-ID: <119110.c833276823@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-833276823
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have an sample config to test this ?

```
{ config, lib, pkgs, ... }:
{
  systemd.services.peertube.path = [ pkgs.prosody ];

  services.peertube = {
    enable = true;
    localDomain = "example.local";
    enableWebHttps = true;

    redis.createLocally = true;
    redis.enableUnixSocket = true;

    database.createLocally = true;
    database.name = "example_peertube";
    database.user = "peertube";

    smtp.createLocally = false;

    settings = {
      log = {
        level = "debug";
      };
    };
  };

  services.nginx = {
    enable = true;
    virtualHosts."example.local" = {
      forceSSL = lib.mkForce true;
      enableACME = lib.mkForce false;
      sslCertificate    = "/var/lib/cert/default.crt";
      sslCertificateKey = "/var/lib/cert/default.key";
      extraConfig = ''
        location / {
          proxy_pass        http://127.0.0.1:9000;
          proxy_set_header  Host $host;
          proxy_set_header  X-Real-IP $remote_addr;
          proxy_set_header  X-Forwarded-For $proxy_add_x_forwarded_for;
          proxy_set_header  X-Forwarded-Proto http;

          client_max_body_size 4G;
          proxy_connect_timeout       600;
          proxy_send_timeout          600;
          proxy_read_timeout          600;
        }
      '';
    };
  };
}

```
