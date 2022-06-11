From: "reivilibre" <reivilibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Miniflux: Permissions in systemd service make it difficult to use UNIX sockets
Date: Sat, 11 Jun 2022 13:03:08 +0000
Message-ID: <177284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177284
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

It doesn't seem to be possible to connect to UNIX sockets placed in `/run/miniflux` because the `RuntimeDirectoryMode` has been set to `0700` [here](https://github.com/NixOS/nixpkgs/blob/ae97783277642d9c4b20d99f43e87e3989b3e2e3/nixos/modules/services/web-apps/miniflux.nix#L96), which means that other processes can't access the directory to connect to the socket.

### Steps To Reproduce

1. Install some config like
```nix
{ config, pkgs, types, lib, ... }:

{
  services.miniflux = {
    enable = true;
    config = {
      # Listen on a UNIX socket:
      LISTEN_ADDR = "/run/miniflux/miniflux.sock";
    };
  };

  services.nginx.virtualHosts."miniflux.example.com" = {
    forceSSL = true;
    enableACME = true;
    locations."/" = {
      proxyPass = "http://unix:/run/miniflux/miniflux.socket:";
    };
  };
  # It's not possible to override: I get told that there are conflicting options
  # systemd.services.miniflux.serviceConfig.RuntimeDirectoryMode = "0755";
}
```
2. Receive 502 Gateway errors with Nginx reporting `13` `Permission denied` errors.

It doesn't seem to be possible to override as I will get told off for conflicting options:
```
error: The option `systemd.services.miniflux.serviceConfig.RuntimeDirectoryMode' has conflicting definition values:
       - In `/nix/store/0xnpkz5am6nrvnbphlg81izwd9dmbzfl-source/nixos/modules/services/web-apps/miniflux.nix': "0700"
       - In `/nix/store/qwcrxpk6q7hcvr1zkp3lgii1q1qdxrxc-source/nixos/pea/modules/miniflux.nix': "0755"
```
### Expected behaviour

I think the default mode of `0755` would be expected, so that I can choose to use UNIX sockets if I wish.
(Is there a good reason this isn't the case?)

### Screenshots

### Additional context

I'm very new to NixOS so I might be missing a way to override this.

Otherwise, I'm happy to make a PR if that would be accepted?

### Notify maintainers

@rvolosatovs @benpye

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.117, NixOS, 22.05 (Quokka), 22.05.20220610.8b66e3f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-21.11.337754.cc257c49c49, unstablepkgs-22.11pre381218.17b62c338f2"`
 - nixpkgs: `/nix/store/apz5b280q5nrjm5lvbmcr3zkw6n59amf-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177284
