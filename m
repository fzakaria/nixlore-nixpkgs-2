From: "Sleepful" <Sleepful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: `forceSSL` breaks `enableACME`
Date: Fri, 01 Mar 2024 20:25:40 +0000
Message-ID: <239987.c1973865329@nixpkgs.nixlore.dev>
In-Reply-To: <239987@nixpkgs.nixlore.dev>
References: <239987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239987#issuecomment-1973865329
X-GitHub-Login: Sleepful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ChrisDeadman 

I am no longer using `forceSSL` nor `enableACME`, now I use `onlySSL` and it works better.
First you add a catchall for the challenge:

```nix
      "acmechallenge.domain.tld" = {
        # Catchall vhost, will redirect users to HTTPS for all vhosts
        serverAliases = [ "*.domain.tld" ];
        locations."/.well-known/acme-challenge" = {
          root = acme.webroot;
        };
        locations."/" = {
          return = "301 https://$host$request_uri";
        };
```
Then you add your vhosts with `onlySSL`

```nix
      "subdomain.domain.tld " = {
        onlySSL = true;
        useACMEHost = "domain.tld";
      };
```

This requires

```nix
  security.acme.certs."domain.tld" = {
    webroot = acme.webroot;
    extraDomainNames = [ "subdomain.domain.tld" ];
  };
```
The problem with `forceSSL` is that it creates a vhost for the `http` route which redirects to the `https` version, this obscures the catch-all for the challenge.
