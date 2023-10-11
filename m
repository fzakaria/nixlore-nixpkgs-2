From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add `services.shiori.webroot` setting
Date: Wed, 11 Oct 2023 01:58:06 +0000
Message-ID: <260328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260328
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Shiori supports a `--webroot` flag, to be able to host it in a non-root base URL.

### Steps to reproduce

1. Set `services.shiori.enable = true;` and `services.nginx.virtualHosts."${config.networking.fqdn}".locations."/shiori/".proxyPass = "http://127.0.0.1:${toString config.services.shiori.port}";`
2. Run `sudo nixos-rebuild switch`
3. Try to access `/shiori/` on the nginx URL

This just shows a "Resource Not Found" message, with a message like this in the service log:

> time="2023-10-11T14:56:00+13:00" level=warning msg="GET /shiori/" proto=HTTP/1.1 remote="127.0.0.1:51984" reqlen=0 size=18 status=404

Setting `proxyPass = "http://127.0.0.1:${toString config.services.shiori.port}/";` (note the trailing slash, as recommended [here](https://serverfault.com/a/870620/11292)) does not work; going to `[…]/shiori/` will just redirect to `[…]/login?dst=%2F`, cutting off the `/shiori` part of the URL.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.4112.5a237aecb572`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Workaround: By duplicating some of [the existing code](https://github.com/NixOS/nixpkgs/blob/5a237aecb57296f67276ac9ab296a41c23981f56/nixos/modules/services/web-apps/shiori.nix) it's possible to force a fix like this:

```nix
{
  shiori.serviceConfig.ExecStart = lib.mkForce ''
    ${config.services.shiori.package}/bin/shiori serve --address '${config.services.shiori.address}' --port '${toString config.services.shiori.port}' --webroot /shiori/
  '';
}
```

@minijackson

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260328
