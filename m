From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make sslCertificate and sslCertificateKey nullable
Date: Sat, 10 Apr 2021 14:22:08 +0000
Message-ID: <119039.c817144336@nixpkgs.nixlore.dev>
In-Reply-To: <119039@nixpkgs.nixlore.dev>
References: <119039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119039#issuecomment-817144336
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ncfavier can you please share some example nixos configuration to demonstrate how you are using this?

```nix
{
  services.nginx.virtualHosts = {
    "foo.example.com" = {
      forceSSL = true;
      enableACME = true;
      root = "/var/lib/www/foo";
    };

    default = {
      default = true;
      addSSL = true;
      extraConfig = ''
        ssl_reject_handshake on;
        return 444;
      '';
    };
  };
}
```

The scenario here is that I have a wildcard A record for `*.example.com`, but if someone tries to connect to `bar.example.com`, which I don't serve, over HTTPS, then they should get an SSL_ERROR_UNRECOGNIZED_NAME_ALERT error, rather than an SSL_ERROR_BAD_CERT_DOMAIN.
