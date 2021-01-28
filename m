From: "rubenmoor" <rubenmoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Fixes for account creation and remove tmpfiles usage
Date: Thu, 28 Jan 2021 22:16:33 +0000
Message-ID: <106857.c769435364@nixpkgs.nixlore.dev>
In-Reply-To: <106857@nixpkgs.nixlore.dev>
References: <106857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106857#issuecomment-769435364
X-GitHub-Login: rubenmoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: I am not sure whether or not the issue I describe below is related, as I am using `nginx` whereas https://github.com/NixOS/nixpkgs/issues/106603 is about lighttpd. I attached the relevant configuration at the end of this comment.

Referring to https://github.com/NixOS/nixpkgs/issues/106603, that this pull request addresses among others, I still get the 403, using nixops on an AWS EC2 instance.

    nix-shell> nixops deploy -d staging

    main............> Jan 28 22:11:30 serendipity acme-staging.rubenmoor.net-start[17863]: 2021/01/28 22:11:30 [INFO] [staging.rubenmoor.net] acme: Trying to solve HTTP-01
    main............> Jan 28 22:11:36 serendipity acme-staging.rubenmoor.net-start[17863]: 2021/01/28 22:11:36 [INFO] Deactivating auth: https://acme-v02.api.letsencrypt.org/acme/authz-v3/10432246082
    main............> Jan 28 22:11:36 serendipity acme-staging.rubenmoor.net-start[17863]: 2021/01/28 22:11:36 [INFO] Unable to deactivate the authorization: https://acme-v02.api.letsencrypt.org/acme/authz-v3/10432246082
    main............> Jan 28 22:11:36 serendipity acme-staging.rubenmoor.net-start[17863]: 2021/01/28 22:11:36 Could not obtain certificates:
    main............> Jan 28 22:11:36 serendipity acme-staging.rubenmoor.net-start[17863]:         error: one or more domains had a problem:
    main............> Jan 28 22:11:36 serendipity acme-staging.rubenmoor.net-start[17863]: [staging.rubenmoor.net] acme: error: 403 :: urn:ietf:params:acme:error:unauthorized :: Invalid response from http://staging.rubenmoor.net/.well-known/acme-challenge/gLk9Zwwlz1RTXqPBWyOC2i0xuQTDaLtd7nUk89Fl6WA [54.93.104.227]: "<html>\r\n<head><title>403 Forbidden</title></head>\r\n<body>\r\n<h1>403 Forbidden</h1>\r\n<hr>nginx\r\n", url:
    main............> Jan 28 22:11:36 serendipity systemd[1]: acme-staging.rubenmoor.net.service: Main process exited, code=exited, status=1/FAILURE
    main............> Jan 28 22:11:36 serendipity systemd[1]: acme-staging.rubenmoor.net.service: Failed with result 'exit-code'.
    main............> Jan 28 22:11:36 serendipity systemd[1]: Failed to start Renew ACME certificate for staging.rubenmoor.net.
    main............> Jan 28 22:11:36 serendipity systemd[1]: acme-staging.rubenmoor.net.service: Consumed 97ms CPU time, received 14.5K IP traffic, sent 7.3K IP traffic.

This is my `shell.nix` to point to a local clone of `nixpkgs`: https://github.com/m1cr0man/nixpkgs.git:master
```
let
  # acme bugfix on 20.09
  pkgsSrc = ~/nixpkgs;

  pkgs = (import pkgsSrc {});
in
pkgs.stdenv.mkDerivation rec {
  name = "nixops-env";
  buildInputs = with pkgs; [ awscli pkgs.nixops ];
  shellHook = ''
    [ -f ~/.aws/vars ] && . ~/.aws/vars
    export NIX_PATH=${pkgs.path}:nixpkgs=${pkgs.path}:.
  '';
}
```
And I can confirm that, upon visiting http://staging.rubenmoor.net/.well-known/acme-challenge/gLk9Zwwlz1RTXqPBWyOC2i0xuQTDaLtd7nUk89Fl6WA in a browser, that there is 403.

My nixops deployment configuration:
```
    services = {
      nginx = { # provide acme challenge for ssl certificates
        enable = true;
        virtualHosts = {
          "acme-staging.rubenmoor.net" = {
            serverAliases = [ "staging.rubenmoor.net"];
            locations."/.well-known/acme-challenge" = {
              extraConfig = "autoindex on;";
              root = "/var/lib/acme/.challenges";
            };
            locations."/" = {
              return = "301 https://$host$request_uri";
            };
          };
        };
      };
    };
    security.acme = {
      acceptTerms = true;
      certs."staging.rubenmoor.net" = {
        webroot = "/var/lib/acme/.challenges";
        email = "myemail@gmail.com";
        # subdomains
        # extraDomainNames = [ "foo.domain.name"];
      };
    };
    systemd.services = {
      backend = {
        description = "Serendipity Platform server";
        wantedBy = [ "multi-user.target" ];
        after = [ "mysql.service" "acme-staging.rubenmoor.net.service" ];
        preStart = ''
          rm -rf /root/public
          mkdir -p /root/public/media
          cp ${frontend}/bin/* /root/public/
          staticdir=$(${backend}/bin/backend --get-data-file-path)
          cp -r $staticdir/static/* /root/public/
        '';
        serviceConfig = {
          ExecStart = ''
            ${backend}/bin/backend \
              --public-directory /root/public \
              --media-directory /root/public/media \
              --port 443 \
              --url https://staging.rubenmoor.net \
              --certificate-file /var/lib/acme/staging.rubenmoor.net/fullchain.pem \
              --key-file /var/lib/acme/staging.rubenmoor.net/key.pem
          '';
        };
      };
    };
```
