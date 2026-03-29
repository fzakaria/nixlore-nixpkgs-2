From: "louwers" <louwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: `verdaccio` npm registry
Date: Sun, 29 Mar 2026 13:08:04 +0000
Message-ID: <232762.c4150129884@nixpkgs.nixlore.dev>
In-Reply-To: <232762@nixpkgs.nixlore.dev>
References: <232762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232762#issuecomment-4150129884
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi folks, I set up Verdaccio with a container. Just leaving this here in case it is helpful to someone.

```nix
{ config, pkgs, ... }:

let
  verdaccioPort = "4873";
  domain = "npm.mydomain.nl";
in
{
  virtualisation.oci-containers.containers.verdaccio = {
    image = "verdaccio/verdaccio";
    ports = [ "${verdaccioPort}:${verdaccioPort}" ];
    volumes = [
      "/etc/verdaccio:/verdaccio/conf"
      "/var/lib/verdaccio/storage:/verdaccio/storage"
      "/var/lib/verdaccio/plugins:/verdaccio/plugins"
    ];
  };
  systemd.tmpfiles.settings.verdaccio."/var/lib/verdaccio".d = {
    user = "10001";
    group = "65533";
    mode = "2750";
  };
  systemd.tmpfiles.settings.verdaccio."/etc/verdaccio".d = {
    user = "10001";
    group = "65533";
    mode = "2750";
  };

  environment.etc."verdaccio/config.yaml" = {
    uid = 10001;
    gid = 65533;
    mode = "0644";
    source = (pkgs.formats.yaml { }).generate "verdaccio-config.yml" {
      storage = "/verdaccio/storage";
      web.title = "Verdaccio";
      auth.htpasswd = {
        max_users = 1;
        file = "./htpasswd";
        algorithm = "bcrypt";
        rounds = 10;
      };
      uplinks.npmjs.url = "https://registry.npmjs.org/";
      packages = {
        "@*/*" = {
          access = "$all";
          publish = "$authenticated";
          unpublish = "$authenticated";
          proxy = "npmjs";
        };
        "**" = {
          access = "$all";
          publish = "$authenticated";
          unpublish = "$authenticated";
          proxy = "npmjs";
        };
      };
      server = {
        keepAliveTimeout = 60;
        dotfiles = "ignore";
      };
      middlewares.audit.enabled = true;
      filters."@verdaccio/package-filter" = { };
      log = {
        type = "stdout";
        format = "pretty";
        level = "http";
      };
      i18n.web = "en-US";
    };
  };

  services.caddy.virtualHosts.${domain}.extraConfig = ''
    reverse_proxy http://127.0.0.1:${verdaccioPort}
  '';
}
```
