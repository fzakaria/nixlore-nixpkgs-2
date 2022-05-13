From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `services.mosquitto`: missing support for `bind_interface` option
Date: Fri, 13 May 2022 23:55:55 +0000
Message-ID: <172944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172944
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[`mosquitto.conf`'s documentation](https://mosquitto.org/man/mosquitto-conf-5.html) lists a listener option called `bind_interface` that can be used to listen for incoming network connections only on the specified interface. Unfortunately `services.mosquitto.listener.*.settings` does not accept this option.

### Steps To Reproduce
Steps to reproduce the behavior:
```nix
{
  services.mosquitto = {
    enable = true;
    listeners = [{
      settings.bind_interface = "tailscale0";
    }];
  };
}
```

### Expected behavior
This should evaluate cleanly.

### Output
```console
> nix flake check
error:
       Failed assertions:
       - Invalid config key services.mosquitto.listener.0.bind_interface.
(use '--show-trace' to show detailed location information)
```

Incidentally, that assertion message drops the `settings` component in the attribute path, it might be nice to fix that.

### Notify maintainers
@pennae

### Metadata

```console
[user@system:~]$ nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3.1`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.8.0`
 - channels(lily): `"darwin, home-manager"`
 - channels(root): `"nixpkgs-21.11pre330171.92204897f3d"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172944
