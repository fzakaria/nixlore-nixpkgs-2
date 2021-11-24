From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginxMainline: enable ktls support
Date: Wed, 24 Nov 2021 16:55:58 +0000
Message-ID: <147027.c978057978@nixpkgs.nixlore.dev>
In-Reply-To: <147027@nixpkgs.nixlore.dev>
References: <147027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147027#issuecomment-978057978
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An error will occur at startup with these parameters:
```
  services.nginx = {
    enable = true;
    package = pkgs.nginxStable;
    virtualHosts."test.local" = {
      addSSL = true;
      forceSSL = false;
      enableACME = false;
      sslCertificate    = "/var/lib/cert/default.crt";
      sslCertificateKey = "/var/lib/cert/default.key";
      kTLS = true;
    };
  };
```
The `eval` is not affected by.
