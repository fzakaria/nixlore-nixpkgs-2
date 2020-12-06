From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme and murmur incompatibilities in 20.09
Date: Sun, 06 Dec 2020 17:22:22 +0000
Message-ID: <106068.c739534275@nixpkgs.nixlore.dev>
In-Reply-To: <106068@nixpkgs.nixlore.dev>
References: <106068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106068#issuecomment-739534275
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To let multiple independent users access one certificate I do the following:
```nix
{
  security.acme = {
    certs."example.com" = {
      group = "example-com";
    };

    # etc
  };

  # Allow read access to ACME certificate
  # to specific (service) users.
  users.groups."example-com".members = [ "murmur" "nginx" ];

  services.murmur.extraConfig = ''
    sslCert=/var/lib/acme/example.com/fullchain.pem
    sslKey=/var/lib/acme/example.com/key.pem
  '';

}
```
