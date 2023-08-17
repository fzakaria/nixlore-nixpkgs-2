From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paperless: hardcoding ADMIN_{USER,PASSWORD} doesn't seem to work
Date: Thu, 17 Aug 2023 16:22:30 +0000
Message-ID: <249767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249767
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I just want to use Paperless and I'm having a heck of a time even getting the web ui to work.

### config

```
{ config, pkgs, ... }:

{
  config = {
    networking.firewall.allowedTCPPorts = [ config.services.paperless.port ];
    services.paperless = {
      enable = true;
      address = "0.0.0.0";
      port = 58080;
      extraConfig = {
        # PAPERLESS_AUTO_LOGIN_USERNAME = "admin";
        PAPERLESS_ADMIN_USER = "cole";
        PAPERLESS_ADMIN_PASSWORD = "cole";
      };
    };
    systemd.services.paperless-scheduler.after = [ "var-lib-paperless.mount" ];
    systemd.services.paperless-consumer.after = [ "var-lib-paperless.mount" ];
    systemd.services.paperless-web.after = [ "var-lib-paperless.mount" ];
  };
}
```

Yet, I can't login to the web ui with "cole" / "cole".

Filed upstream as well: https://github.com/paperless-ngx/paperless-ngx/issues/4010

This is current `nixos-unstable` w/ `paperless-ngx-1.17.0`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249767
