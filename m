From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `captive-browser` does not start
Date: Wed, 02 Nov 2022 17:43:07 +0000
Message-ID: <199200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199200
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
captive browser exits with an error message:
```
2022/11/02 18:26:54 Obtaining DHCP DNS server...
read_config: /etc/dhcpcd.conf: No such file or directory
2022/11/02 18:26:55 Failed to execute dhcp-dns: exit status 1
```

This is true regardless of whether there is a captive portal on the uplink.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `programs.captive-browser.enable`
2. Run `captive-browser`
3. error message

### Expected behavior
No error and a browser starts.

### Additional context
It's not immediately obvious to me at what point the dhcpcd module stopped exposing its config file.

This occurred on a network on which I'm pretty certain there is a captive portal. I also tested on my home network with no captive portal, but got the same result.

### Notify maintainers
@Ma27 (busy, I know)
@pennae (for dhcpcd)

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.75, NixOS, 22.05 (Quokka), 22.05.20221030.26eb67a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/etc/nix/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199200
