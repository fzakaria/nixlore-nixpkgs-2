From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Sat, 13 Mar 2021 19:40:23 +0000
Message-ID: <112322.c798773881@nixpkgs.nixlore.dev>
In-Reply-To: <112322@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#issuecomment-798773881
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tashian I'm short on time right now but there actually already are options for enabling ACME. https://nixos.org/manual/nixos/stable/options.html#opt-services.nginx.virtualHosts._name_.enableACME is the option for nginx (Page loads really slow) and there exists the same option for apache2. As most services use these as reverse proxies almost every service has this builtin and otherwise you can and usually need to put them as a reverse proxy in front.

https://nixos.org/manual/nixos/stable/#module-security-acme-nginx is a bigger example from the official manual and I use step-ca in my test setup the following way:

```nix
{
  security.acme.server = "https://localhost:9443/acme/acme/directory";
  security.acme.email = "root@example.org";
  security.acme.acceptTerms = true;

  services.step-ca = {
    enable = true;
    address = "127.0.0.1";
    port = 9443;
    intermediatePasswordFile = "/etc/nixos/secrets/pi-smallstep-ca"; # FIXME is world readable
    settings = {
      dnsNames = ["localhost"];
      root = ../../../secrets/root_ca.crt;
      crt = ../../../secrets/intermediate_ca.crt;
      key = ../../../secrets/intermediate_ca.key;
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
}
```
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme.nix contains the source of the acme module. The default seems to be checking daily for renewal which can also be configured. I don't know how good support for mTLS is but this would probably need to be implemented into nginx if it isn't already. If there is a simple config flag then you could also easily enable this in your local configuration.

I don't know how well the services work with updating the certificate but that could probably be found out easily.
Edit: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/nginx/default.nix#L820 seems like nginx automatically reloads on renewal although I didn't read the code that thoroughly.
