From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doc: another acme wildcard example
Date: Tue, 03 May 2022 18:22:19 +0000
Message-ID: <171427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171427
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to contribute to the ACME wildcard documentation but it's still in XML and I'm not sure of the process. Basically, I made it work with vultr like this:
```nix
let dnsName = "my.domain.com"; in {
      # ...
      services.nginx.virtualHosts.${dnsName} = {
        serverAliases = [ "*.${dnsName}" ];
        enableACME = true;
      };

      # To set up Vultr API key:
      # - add user in vultr and only give access to DNS
      # - edit user, set allowed IP address to this host, copy API key
      # Run this on the server as root:
      # mkdir -p /var/lib/secrets
      # chmod 711 /var/lib/secrets
      # cat > /var/lib/secrets/vultr.key
      # <paste the vultr api key>
      # <ctrl+d>
      # chmod 400 /var/lib/secrets/vultr.key
      # chown acme /var/lib/secrets/vultr.key
      security.acme.certs.${dnsName} = {
        dnsProvider = "vultr";
        credentialsFile = pkgs.writeText "vultr-dns.env" ''
          VULTR_API_KEY_FILE=/var/lib/secrets/vultr.key
        '';
        # Disable webroot auth method
        webroot = lib.mkForce null;
      };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171427
