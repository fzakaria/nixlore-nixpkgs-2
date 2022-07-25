From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: allow per-vhost SSL config
Date: Mon, 25 Jul 2022 19:56:25 +0000
Message-ID: <181478.c1194553896@nixpkgs.nixlore.dev>
In-Reply-To: <181478@nixpkgs.nixlore.dev>
References: <181478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181478#issuecomment-1194553896
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I am not mistaken, the `Server` block has a higher priority than the `http` block.
Would be a better variant
```
  services.nginx = {
    ...
    sslCiphers = "DEFAULT:!SSL:!SSLv2:!SSLv3:!TLSv1;";
    sslProtocols = "TLSv1.1 TLSv1.2 TLSv1.3";
    ...

    virtualHosts."test1.local" = {
    ...
    };

    virtualHosts."test2.local" = {
      ...
      sslCiphers = "ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-GCM-SHA256:DHE-RSA-AES256-GCM-SHA384;";
      sslProtocols = "TLSv1.3";
      ...
    };
  };
```
```
http {
  ...
  ssl_ciphers DEFAULT:!SSL:!SSLv2:!SSLv3:!TLSv1;
  ssl_protocols TLSv1.1 TLSv1.2 TLSv1.3;
  ...
  server {
    ...
    server_name test1.local;
    ...
  }
  server {
    ...
    server_name test2.local;
    ...
    ssl_ciphers ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-GCM-SHA256:DHE-RSA-AES256-GCM-SHA384;
    ssl_protocols TLSv1.3;
    ...
  }
```

For site `test1.local` it makes no sense to duplicate the parameters from the `http` block.
