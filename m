From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme/letsencrypt: Obtaining `extraDomainNames` certs fails if nginx default server is configured
Date: Sun, 10 Jul 2022 12:55:41 +0000
Message-ID: <180980.c1179723811@nixpkgs.nixlore.dev>
In-Reply-To: <180980@nixpkgs.nixlore.dev>
References: <180980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180980#issuecomment-1179723811
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this NixOS config as a workaround instead, restricting the `return 404` (that was before on the `server` level) to be inside `location /`:
```nix
{
  services.nginx = {
    enable = true;
    virtualHosts = {

      # Configure dummy default servers that return `404 Not Found`.
      # Without this, an arbitrary vhost will be picked for answering requests
      # that do not match any configured vhost (namely, the first one rendered into `nginx.conf`)!
      # See:
      #     https://serverfault.com/questions/420351/best-way-to-prevent-default-server
      # We must allow the `/.well-known/acme-challenge` to not break LetsEncrypt ACME `extraDomainNames`, see issue:
      #     acme/letsencrypt: Obtaining extraDomainNames certs fails if nginx default server is configured
      # (https://github.com/NixOS/nixpkgs/issues/180980).
      # The root is the default of `security.acme.certs.<name>.webroot`, see:
      # * https://github.com/NixOS/nixpkgs/blob/09b76341b3eb1e3f72ebfc29c7fe04c20bdb92de/nixos/modules/security/acme/default.nix#L468
      # * https://github.com/NixOS/nixpkgs/blob/71d7a4c037dc4f3e98d5c4a81b941933cf5bf675/nixos/modules/services/web-servers/nginx/default.nix#L280
      "defaultDummy404" = {
        default = true;
        serverName = "_";
        locations."/".extraConfig = "return 404;";
        locations."/.well-known/acme-challenge".root = "/var/lib/acme/acme-challenge";
      };
      "defaultDummy404ssl" =
        let
          # A self-signed certificate, just to render "Not Found" messages.
          snakeoilCert = pkgs.runCommand "nginx-snakeoil-cert" { buildInputs = [ pkgs.openssl ]; } ''
            mkdir "$out"
            openssl req -newkey rsa:4096 -x509 -sha256 -days 36500 -subj '/CN=Snakeoil CA' -nodes -out "$out/cert.pem" -keyout "$out/cert.key"
          '';
        in
          # Note: Enabling this catch-all SSL dummy default_server breaks HTTPS clients without SNI, see
          #   https://trac.nginx.org/nginx/ticket/195#comment:11
          # That's OK for us, as we require SNI anyway since we run multiple domains on the same IP.
          # That's also why we use `proxy_ssl_server_name on;` for all `proxy_pass` settings.
          {
            default = true;
            serverName = "_";
            locations."/".extraConfig = "return 404;";
            locations."/.well-known/acme-challenge".root = "/var/lib/acme/acme-challenge";
            # Dummy SSL config
            onlySSL = true;
            sslCertificate = "${snakeoilCert}/cert.pem";
            sslCertificateKey = "${snakeoilCert}/cert.key";
          };

    };
  };
}
```
