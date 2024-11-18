From: "nikp123" <nikp123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager fails to connect to enterprise network
Date: Mon, 18 Nov 2024 11:19:29 +0000
Message-ID: <193646.c2482751316@nixpkgs.nixlore.dev>
In-Reply-To: <193646@nixpkgs.nixlore.dev>
References: <193646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193646#issuecomment-2482751316
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone following this thread, you need to have the following in order to enable wpa_supplicant 2.11 or above to connect to eduroam:
```nix
  systemd.services.wpa_supplicant.environment.OPENSSL_CONF =
    pkgs.writeText "openssl.cnf" ''
      openssl_conf = openssl_init
      [openssl_init]
      ssl_conf = ssl_sect
      [ssl_sect]
      system_default = system_default_sect
      [system_default_sect]
      Options = UnsafeLegacyRenegotiation
      [system_default_sect]
      CipherString = Default:@SECLEVEL=0
    '';
```

Credit goes to [this person](https://discourse.nixos.org/t/cannot-connect-to-wpa-enterprise-network/22912/13)
