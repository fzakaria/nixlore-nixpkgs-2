From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: acme/letsencrypt: Obtaining `extraDomainNames` certs fails if nginx default server is configured
Date: Sun, 10 Jul 2022 11:35:43 +0000
Message-ID: <180980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180980
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that the NixOS ACME module is somehow incompatible with defining an nginx `default_server` block.

My server uses this ACME config:

```nix
{
  # LetsEncrypt: Add `Subject Alt Name`s.
  security.acme.certs."nh2.me".extraDomainNames = [
    "muc.nh2.me"
    "uploads.xmpp.nh2.me"
  ];
}
```

This works by itself and renews its certificate. But the following improvement I tried to make to my `nginx` config breaks it:

In nginx, by default, the _first_ `server {}` block configured will reply to requests for all domains, even those that you have not configured it to answer to. This is described in: https://serverfault.com/questions/420351/best-way-to-prevent-default-server

This is often not desired, because it results in seemingly random pages to be loaded. Instead, most people want to see `HTTP 404` if a user accesses the server on a DNS domain that is not supposed to serve HTTP.
For example, if I have the Matrix Synapse/Element chat server and UI enabled, going to `muc.nh2.me` in the browser will bring me to its UI, even though these two have nothing to do with each other!

Thus, I tried to usethe following `default_server` config to return HTTP code 404 on HTTP/HTTPs.

Unfortunately, that led to HTTP 404 being returned for the `extraDomainNames` validation requests!

```nix
{
  services.nginx = {
    enable = true;
    commonHttpConfig =
      let
        snakeoilCert = pkgs.runCommand "nginx-snakeoil-cert" {
          buildInputs = [ pkgs.openssl ];
        } ''
          mkdir "$out"
          openssl req -newkey rsa:4096 -x509 -sha256 -days 36500 \
            -subj '/CN=Snakeoil CA' -nodes \
            -out "$out/cert.pem" -keyout "$out/cert.key"
        '';
      in
        ''
          # Catch-all dummy default_servers so that we only serve domains
          # we actively declare in `server_name`s; see
          #   https://serverfault.com/questions/420351/best-way-to-prevent-default-server
          server {
            listen      80 default_server;
            listen [::]:80 default_server;
            server_name _;
            return 404;
          }
          # Note: Enabling this catch-all SSL dummy default_server breaks HTTPS
          # clients without SNI, see
          #   https://trac.nginx.org/nginx/ticket/195#comment:11
          # That's OK for us, as we require SNI anyway since we run multiple
          # domains on the same IP.
          # That's also why we use `proxy_ssl_server_name on;` for all `proxy_pass`
          # settings.
          server {
            listen      443 ssl default_server;
            listen [::]:443 ssl default_server;
            server_name _;
            # Make clients that connect to this fail with an SSL error
            # by disabling all ciphers.
            ssl_ciphers aNULL;
            # nginx forces us to declare an SSL certificate, so we just
            # give a self-signed snakeoil certificate (as above we will
            # make the connection fail anyway due to empty allowed ciphers).
            ssl_certificate ${snakeoilCert}/cert.pem;
            ssl_certificate_key ${snakeoilCert}/cert.key;
            return 404;
          }
        '';
```

The LetsEncrypt error I got during NixOS system activation:

```
Jul 10 12:02:06 nh2me acme-nh2.me-start[6723]: [muc.nh2.me] acme: error: 403 :: urn:ietf:params:acme:error:unauthorized :: MY_IP: Invalid response from http://muc.nh2.me/.well-known/acme-challenge/...: 404
Jul 10 12:02:06 nh2me acme-nh2.me-start[6723]: [uploads.xmpp.nh2.me] acme: error: 403 :: urn:ietf:params:acme:error:unauthorized :: MY_IP: Invalid response from http://uploads.xmpp.nh2.me/.well-known/acme-challenge/...: 404
```

### Expected behavior

Renewing `extraDomainNames` should work even with an nginx default server configured.

### Notify maintainers

CC @m1cr0man wo is knowledgeable in ACME

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180980
