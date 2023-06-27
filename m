From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: set extraDomainNames for acme
Date: Tue, 27 Jun 2023 19:53:15 +0000
Message-ID: <239982.c1610125467@nixpkgs.nixlore.dev>
In-Reply-To: <239982@nixpkgs.nixlore.dev>
References: <239982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239982#issuecomment-1610125467
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does this merge properly if you have multiple virtual hosts using the same useACMEHost value?

Good catch.  Currently, it does not.

> does this PR solve a specific problem you are having in your configuration?

This does solve a problem, which I do not have because I do not use `serverAliases`.

The problem occurs when the acme module (lego) uses caddy to complete http-01 challenges.

- The acme module is needed because the service FOO which uses those certs needs to get notified when the certs are renewed.
- caddy is needed because it is used as a reverse proxy for some other services.
- http-01 challenge is used because dns-01 is not possible. tls-alpn-01 challenge is similar to http-01 challenge here.

In this case, it's easy to overlook that `extraDomainNames` needs to be set to `serverAliases`.  I guess that's why the nginx module sets it.

An example for FOO is [NixOS Mailserver][1] with non-empty `mailserver.certificateDomains` and `mailserver.certificateScheme = "acme"`.

So one decides to mimic the nginx config of NixOS Mailserver for caddy:
```nix
{ config, ... }:

let
  fqdn = "mail.example.com";
in
{
  mailserver = {
    ...
    fqdn = "mail.example.com";
    certificateDomains = [ "imap.example.com" ];
    certificateScheme = "acme";
  };
  services.caddy = {
    ...
    virtualHosts.${fqdn} = {
      useACMEHost = fqdn;
      serverAliases = config.mailserver.certificateDomains;
      extraConfig = ''
        file_server /.well-known/acme-challenge/* {
          root ${config.security.acme.certs.${fqdn}.webroot}
        }
      '';
    };
  };
  security.acme.certs.${fqdn} = {
    webroot = "...";
    # XXX he overlooks extraDomainNames
  };
}
```

IMHO, setting `extraDomainNames` in caddy module is a good idea.

[1]: https://nixos-mailserver.readthedocs.io/en/nixos-23.05/options.html#mailserver-certificate
